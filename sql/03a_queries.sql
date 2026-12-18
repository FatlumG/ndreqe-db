USE messaging_app;

-- 1. Username-et e anëtarëve të bisedës me titull p.sh. 'Projekti DB'
SELECT Perdoruesi.Username
FROM Perdoruesi
JOIN Anetari_Bisedes ON Perdoruesi.UID = Anetari_Bisedes.UID
JOIN Biseda ON Anetari_Bisedes.CID = Biseda.CID
WHERE Biseda.Titulli = 'Projekti DB';

-- 2. Të gjitha mesazhet e dërguara nga përdoruesi (p.sh. 'ana') në biseda grupore (Lloji = 'grup')
SELECT Mesazhi.Permbajtja, Mesazhi.Koha_Dergimit
FROM Mesazhi
JOIN Perdoruesi ON Mesazhi.UID_Derguesi = Perdoruesi.UID
JOIN Biseda ON Mesazhi.CID = Biseda.CID
WHERE Perdoruesi.Username = 'ana'
  AND Biseda.Lloji = 'grup';

-- 3. Bisedat dhe krijuesit e tyre që kanë të paktën një anëtar nga 'Prishtina'
SELECT DISTINCT Biseda.Titulli, Krijuesi.Username AS Krijuesi
FROM Biseda
JOIN Perdoruesi AS Krijuesi ON Biseda.UID_Krijuesi = Krijuesi.UID
JOIN Anetari_Bisedes ON Biseda.CID = Anetari_Bisedes.CID
JOIN Perdoruesi AS Anetari ON Anetari_Bisedes.UID = Anetari.UID
WHERE Anetari.Qyteti = 'Prishtina';

-- 4. Përdoruesit që janë anëtarë të një bisede, por nuk kanë dërguar asnjëherë mesazh në të
SELECT Perdoruesi.Username, Biseda.Titulli
FROM Anetari_Bisedes
JOIN Perdoruesi ON Anetari_Bisedes.UID = Perdoruesi.UID
JOIN Biseda ON Anetari_Bisedes.CID = Biseda.CID
WHERE NOT EXISTS (
    SELECT *
    FROM Mesazhi
    WHERE Mesazhi.CID = Anetari_Bisedes.CID
      AND Mesazhi.UID_Derguesi = Anetari_Bisedes.UID
);

-- 5. Mesazhet që kanë marrë reagimin 'Zemer' nga më shumë se një përdorues
SELECT Mesazhi.MID, Mesazhi.Permbajtja
FROM Mesazhi
JOIN Reagimi ON Mesazhi.MID = Reagimi.MID
WHERE Reagimi.Emoji = 'Zemer'
GROUP BY Mesazhi.MID, Mesazhi.Permbajtja
HAVING COUNT(DISTINCT Reagimi.UID) > 1;

-- 6. Përdoruesit që kanë dërguar mesazh në 'Projekti DB' OSE kanë reaguar me 'Pelqim' në cilindo mesazh
SELECT Perdoruesi.Username
FROM Perdoruesi
JOIN Mesazhi ON Perdoruesi.UID = Mesazhi.UID_Derguesi
JOIN Biseda ON Mesazhi.CID = Biseda.CID
WHERE Biseda.Titulli = 'Projekti DB'
UNION
SELECT Perdoruesi.Username
FROM Perdoruesi
JOIN Reagimi ON Perdoruesi.UID = Reagimi.UID
WHERE Reagimi.Emoji = 'Pelqim';