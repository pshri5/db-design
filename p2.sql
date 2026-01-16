SELECT 
    m.Movie_Name,
    s.Show_Date,
    s.Show_Time,
    sc.Screen_Name,
    s.Available_Seats,
    m.Duration_Minutes,
    m.Language
FROM 
    `Show` s
JOIN 
    Screen sc ON s.Screen_ID = sc.Screen_ID
JOIN 
    Theatre t ON sc.Theatre_ID = t.Theatre_ID
JOIN 
    Movie m ON s.Movie_ID = m.Movie_ID
WHERE 
    s.Show_Date = '2023-11-20' AND
    t.Theatre_ID = 1
ORDER BY 
    s.Show_Time;