USE messaging_app;

-- View 1: Bisedat aktive (jo të arkivuara)
CREATE VIEW bisedat_aktive AS
SELECT CID, Titulli, Lloji, Data_Krijimit
FROM Biseda
WHERE Arkivuar = 0;

-- Testimi i View 1
SELECT * FROM bisedat_aktive;

-- View 2: Mesazhet bashkë me username-in e dërguesit
CREATE VIEW mesazhet_me_dergues AS
SELECT Mesazhi.MID, Perdoruesi.Username, Mesazhi.Permbajtja, Mesazhi.Koha_Dergimit
FROM Mesazhi
JOIN Perdoruesi ON Mesazhi.UID_Derguesi = Perdoruesi.UID;

-- Testimi i View 2
SELECT * FROM mesazhet_me_dergues;

-- Function: Numëron sa mesazhe ka dërguar një përdorues (sipas UID)
DELIMITER //

CREATE FUNCTION numro_mesazhet(p_uid INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE totali INT;
    SELECT COUNT(*) INTO totali
    FROM Mesazhi
    WHERE UID_Derguesi = p_uid;
    RETURN totali;
END //

DELIMITER ;

-- Testimi i Function
SELECT numro_mesazhet(1) AS Nr_Mesazheve;