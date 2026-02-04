SELECT artist, ROUND(AVG(brightness), 2) AS "Average Mt.Fuji Brightness" FROM views
    WHERE english_title LIKE '%fuji%'
    GROUP BY artist
    ORDER BY "Average Mt.Fuji Brightness" DESC;
