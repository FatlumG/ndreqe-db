USE messaging_app;

-- 4. Mesazhet me më së shumti reagime dhe kush i ka dërguar ato
SELECT m.MID, m.Permbajtja, p.Username AS Derguesi, COUNT(r.RID) AS Nr_Reagimeve
FROM Mesazhi m
JOIN Perdoruesi p ON m.UID_Derguesi = p.UID
JOIN Reagimi r ON m.MID = r.MID
GROUP BY m.MID, m.Permbajtja, p.Username
HAVING COUNT(r.RID) = (
    SELECT MAX(Nr)
    FROM (
        SELECT COUNT(*) AS Nr
        FROM Reagimi
        GROUP BY MID
    ) AS Reagimet
);

-- 5. Bisedat që nuk kanë asnjë mesazh në 30 ditët e fundit
SELECT b.CID, b.Titulli
FROM Biseda b
WHERE NOT EXISTS (
    SELECT 1
    FROM Mesazhi m
    WHERE m.CID = b.CID
      AND m.Koha_Dergimit >= DATE_SUB(NOW(), INTERVAL 30 DAY)
);

-- 6. Përdoruesit që kanë lexuar më shumë se 80% të mesazheve në bisedat ku janë anëtarë
SELECT p.UID, p.Username,
       COUNT(DISTINCT lm.MID) AS Te_Lexuara,
       COUNT(DISTINCT m.MID) AS Totali
FROM Perdoruesi p
JOIN Anetari_Bisedes ab ON p.UID = ab.UID
JOIN Mesazhi m ON ab.CID = m.CID
LEFT JOIN Leximi_Mesazhit lm ON m.MID = lm.MID AND lm.UID = p.UID
GROUP BY p.UID, p.Username
HAVING COUNT(DISTINCT m.MID) > 0
   AND COUNT(DISTINCT lm.MID) / COUNT(DISTINCT m.MID) > 0.8;