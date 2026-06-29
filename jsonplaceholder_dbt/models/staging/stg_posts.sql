SELECT
    id AS post_id,
    user_id,
    title,
    body
FROM {{ source('jsonplaceholder', 'posts_raw') }}