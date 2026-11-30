with songs as (
    select * from {{ ref('stg_songs') }}
),
af as (
    select * from {{ ref('stg_acoustic_features') }}
)
select
    row_number() over (order by s.song_id) as songkey,
    s.song_id as songid,
    s.song_name as songname,
    replace(coalesce(
        regexp_substr(s.billboard, '[(]''([^'']*)''', 1, 1, 'e', 1),
        regexp_substr(s.billboard, '[(]"([^"]*)"', 1, 1, 'e', 1)
    ), '\\', '') as billboardsongname,
    replace(coalesce(
        regexp_substr(s.billboard, ', u?''([^'']*)''[)]', 1, 1, 'e', 1),
        regexp_substr(s.billboard, ', u?"([^"]*)"[)]', 1, 1, 'e', 1)
    ), '\\', '') as billboardartistcredit,
    regexp_count(s.artists, '''[A-Za-z0-9]{22}'':') as artistcount,
    s.song_type as songtype,
    s.is_explicit as isexplicit,
    case af.musical_key
        when 0 then 'C'      when 1 then 'C#/Db'  when 2 then 'D'
        when 3 then 'D#/Eb'  when 4 then 'E'      when 5 then 'F'
        when 6 then 'F#/Gb'  when 7 then 'G'      when 8 then 'G#/Ab'
        when 9 then 'A'      when 10 then 'A#/Bb' when 11 then 'B'
        else 'No key detected'
    end as keyname,
    case af.mode when 1 then 'Major' when 0 then 'Minor' end as modename,
    af.time_signature as timesignature
from songs s
    join af on af.song_id = s.song_id
