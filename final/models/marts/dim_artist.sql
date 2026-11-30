with artists as (
    select * from {{ ref('stg_artists') }}
)
select
    row_number() over (order by artist_id) as artistkey,
    artist_id as artistid,
    artist_name as artistname,
    followers,
    popularity as artistpopularity,
    artist_type as artisttype,
    main_genre as maingenre,
    genres
from artists
union all
select -1, 'Unknown', 'Unknown', null, 0, 'Unknown', 'Unknown', '[]'
