select
    song_id,
    try_to_number(duration_ms) as duration_ms,
    try_to_number(key) as musical_key,
    try_to_number(mode) as mode,
    try_to_number(time_signature) as time_signature,
    try_to_double(acousticness) as acousticness,
    try_to_double(danceability) as danceability,
    try_to_double(energy) as energy,
    try_to_double(instrumentalness) as instrumentalness,
    try_to_double(liveness) as liveness,
    try_to_double(loudness) as loudness,
    try_to_double(speechiness) as speechiness,
    try_to_double(valence) as valence,
    try_to_double(tempo) as tempo
from {{ source('musicoset', 'acoustic_features') }}
