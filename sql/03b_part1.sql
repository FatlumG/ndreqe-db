USE messaging_app;

-- 1. Perdoruesit qe kane derguar me shume se 50 mesazhe ne muajin e fundit
SELECT UID_Derguesi, COUNT(*) AS Numri_Mesazheve
FROM Mesazhi
WHERE Koha_Dergimit >= DATE_SUB(NOW(), INTERVAL 1 MONTH)
GROUP BY UID_Derguesi
HAVING COUNT(*) > 50;


-- 2. Bisedat qe kane me shume se 10 anetare aktive
SELECT CID, COUNT(*) AS Numri_Anetareve
FROM Anetari_Bisedes
WHERE Statusi_Njoftimeve = 'aktiv'
GROUP BY CID
HAVING COUNT(*) > 10;


-- 3. Top 5 perdoruesit sipas numrit te mesazheve te derguara
SELECT UID_Derguesi, COUNT(*) AS Numri_Mesazheve
FROM Mesazhi
GROUP BY UID_Derguesi
ORDER BY COUNT(*) DESC
LIMIT 5;
