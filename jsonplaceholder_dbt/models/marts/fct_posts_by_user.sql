SELECT
    u.user_id,
    u.name,
    u.username,
    COUNT(p.post_id) AS total_posts
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_posts') }} p
    ON u.user_id = p.user_id
GROUP BY
    u.user_id,
    u.name,
    u.username