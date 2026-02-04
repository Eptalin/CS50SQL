SELECT season, title, topic FROM episodes
    WHERE title LIKE '%weather%'
    OR topic LIKE '%weather%';
