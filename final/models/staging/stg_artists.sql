select
    artist_id,
    name as artist_name,
    try_to_number(followers) as followers,
    try_to_number(popularity) as popularity,
    artist_type,
    main_genre,
    genres,
    trim(image_url) as image_url
from {{ source('musicoset', 'artists') }}
