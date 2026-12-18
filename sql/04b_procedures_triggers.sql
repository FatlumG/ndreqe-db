
USE messaging_app;

-- =========================================
-- 1. PROCEDURE: Arkivimi i nje bisede
-- =========================================

DROP PROCEDURE IF EXISTS arkivo_biseden;

DELIMITER $$

CREATE PROCEDURE arkivo_biseden(IN p_cid INT)
BEGIN
    UPDATE Biseda
    SET Arkivuar = 1
    WHERE CID = p_cid;
END $$

DELIMITER ;

-- Testimi i procedures
CALL arkivo_biseden(1);

SELECT CID, Titulli, Arkivuar
FROM Biseda
WHERE CID = 1;


-- =========================================
-- 2. PROCEDURE: Fshirja logjike e nje mesazhi
-- =========================================

DROP PROCEDURE IF EXISTS fshije_mesazhin;

DELIMITER $$

CREATE PROCEDURE fshije_mesazhin(IN p_mid INT)
BEGIN
    UPDATE Mesazhi
    SET Fshire = 1
    WHERE MID = p_mid;
END $$

DELIMITER ;

-- Testimi i procedures
CALL fshije_mesazhin(16);

SELECT MID, Permbajtja, Fshire
FROM Mesazhi
WHERE MID = 16;


-- =========================================
-- 3. TRIGGER: Ndalimi i mesazheve ne biseda te arkivuara
-- =========================================

DROP TRIGGER IF EXISTS trg_blloko_mesazh_ne_bisede_te_arkivuar;

DELIMITER $$

CREATE TRIGGER trg_blloko_mesazh_ne_bisede_te_arkivuar
BEFORE INSERT ON Mesazhi
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Biseda
        WHERE CID = NEW.CID
          AND Arkivuar = 1
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nuk mund te dergohet mesazh ne bisede te arkivuar';
    END IF;
END $$

DELIMITER ;

-- Testimi i trigger-it:
-- Biseda me CID = 1 eshte arkivuar me proceduren e pare.

SELECT CID, Titulli, Arkivuar
FROM Biseda
WHERE CID = 1;

-- Ky INSERT duhet te deshtoje.
-- Pritet gabimi:
-- ERROR 1644: Nuk mund te dergohet mesazh ne bisede te arkivuar

-- INSERT INTO Mesazhi
-- (CID, UID_Derguesi, Permbajtja, Koha_Dergimit, Lloji, Statusi)
-- VALUES
-- (1, 2, 'Mesazh testues', NOW(), 'tekst', 'derguar');

-- Kontrollojme qe mesazhi nuk eshte shtuar.
SELECT COUNT(*) AS Numri_Mesazheve_Testuese
FROM Mesazhi
WHERE CID = 1
  AND Permbajtja = 'Mesazh testues';


-- =========================================
-- 4. TRIGGER: Username gjithmone me shkronja te vogla
-- =========================================

DROP TRIGGER IF EXISTS trg_username_lowercase;

DELIMITER $$

CREATE TRIGGER trg_username_lowercase
BEFORE INSERT ON Perdoruesi
FOR EACH ROW
BEGIN
    SET NEW.Username = LOWER(NEW.Username);
END $$

DELIMITER ;

-- Testimi i trigger-it
-- Pastrojme te dhenat e testit nese e ekzekutojme perseri.

DELETE FROM Perdoruesi
WHERE Email = 'trigger.test@email.com';

INSERT INTO Perdoruesi
(Emri, Mbiemri, Username, Email, Data_Regjistrimit, Qyteti, Statusi)
VALUES
('Test', 'User', 'TEST_USER', 'trigger.test@email.com',
 '2026-12-18', 'Prishtina', 'aktiv');

-- Username duhet te ruhet si test_user.
SELECT UID, Username, Email
FROM Perdoruesi
WHERE Email = 'trigger.test@email.com';
