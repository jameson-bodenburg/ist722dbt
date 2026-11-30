with albums as (
    select * from {{ ref('stg_albums') }}
)
select
    row_number() over (order by album_id) as albumkey,
    album_id as albumid,
    album_name as albumname,
    billboard as billboardalbumname,
    album_type as albumtype,
    total_tracks as totaltracks,
    popularity as albumpopularity
from albums
union all
select -1, 'Unknown', 'Unknown', null, 'Unknown', 0, null
