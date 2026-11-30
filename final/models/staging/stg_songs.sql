select
    song_id,
    song_name,
    billboard,
    artists,
    regexp_substr(artists, '''([A-Za-z0-9]{22})''', 1, 1, 'e', 1) as first_artist_id,
    try_to_number(popularity) as popularity,
    try_to_boolean(explicit) as is_explicit,
    trim(song_type) as song_type
from {{ source('musicoset', 'songs') }}
