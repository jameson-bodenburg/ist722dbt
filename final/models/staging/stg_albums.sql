select
    album_id,
    name as album_name,
    billboard,
    artists,
    try_to_number(popularity) as popularity,
    try_to_number(total_tracks) as total_tracks,
    album_type,
    trim(image_url) as image_url
from {{ source('musicoset', 'albums') }}
