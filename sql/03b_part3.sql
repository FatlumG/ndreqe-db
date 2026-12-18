
USE messaging_app;

-- 7. Bisedat qe kane mesazhe me bashkengjitje,
-- por nuk kane mesazhe te tipit 'tekst' gjate javes se fundit.

SELECT
    b.CID,
    b.Titulli
FROM Biseda AS b
WHERE EXISTS (
    SELECT 1
    FROM Mesazhi AS m
    JOIN Bashkengjitja AS ba
        ON m.MID = ba.MID
    WHERE m.CID = b.CID
)
AND NOT EXISTS (
    SELECT 1
    FROM Mesazhi AS m
    WHERE m.CID = b.CID
      AND m.Lloji = 'tekst'
      AND m.Koha_Dergimit >= DATE_SUB(NOW(), INTERVAL 7 DAY)
);
