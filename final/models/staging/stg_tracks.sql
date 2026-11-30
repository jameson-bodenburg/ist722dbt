select
    song_id,
    album_id,
    try_to_number(track_number) as track_number,
    case release_date_precision
        when 'day'   then try_to_date(release_date, 'YYYY-MM-DD')
        when 'month' then try_to_date(release_date || '-01', 'YYYY-MM-DD')
        when 'year'  then try_to_date(release_date || '-01-01', 'YYYY-MM-DD')
    end as release_date,
    try_to_number(left(release_date, 4)) as release_year,
    release_date_precision
from {{ source('musicoset', 'tracks') }}
