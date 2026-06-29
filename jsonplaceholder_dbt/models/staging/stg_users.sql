SELECT
    id AS user_id,
    name,
    username,
    email
FROM {{ source('jsonplaceholder', 'users_raw') }}