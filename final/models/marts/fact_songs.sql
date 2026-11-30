with songs as (
    select * from {{ ref('stg_songs') }}
),
tracks as (
    select * from {{ ref('stg_tracks') }}
),
af as (
    select * from {{ ref('stg_acoustic_features') }}
),
d_song as (
    select songkey, songid from {{ ref('dim_song') }}
),
d_artist as (
    select artistkey, artistid from {{ ref('dim_artist') }}
),
d_album as (
    select albumkey, albumid from {{ ref('dim_album') }}
)
select
    ds.songkey,
    coalesce(da.artistkey, -1) as artistkey,
    coalesce(dal.albumkey, -1) as albumkey,
    to_number(to_char(t.release_date, 'YYYYMMDD')) as releasedatekey,
    af.duration_ms as durationms,
    af.acousticness,
    af.danceability,
    af.energy,
    af.instrumentalness,
    af.liveness,
    af.speechiness,
    af.valence,
    af.loudness,
    af.tempo,
    s.popularity as songpopularity
from songs s
    join d_song ds on ds.songid = s.song_id
    join tracks t on t.song_id = s.song_id
    join af on af.song_id = s.song_id
    left join d_artist da on da.artistid = s.first_artist_id
    left join d_album dal on dal.albumid = t.album_id
