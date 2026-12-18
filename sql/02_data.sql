
USE messaging_app;

-- =========================================
-- 1. PERDORUESI
-- =========================================

INSERT INTO Perdoruesi
(UID, Emri, Mbiemri, Username, Email, Data_Regjistrimit, Qyteti, Statusi)
VALUES
(1, 'Ana', 'Krasniqi', 'ana', 'ana.krasniqi@email.com', '2026-01-05', 'Prishtina', 'aktiv'),
(2, 'Arber', 'Berisha', 'arberb', 'arber.berisha@email.com', '2026-01-12', 'Prishtina', 'aktiv'),
(3, 'Blerina', 'Gashi', 'blerina', 'blerina.gashi@email.com', '2026-02-03', 'Prizren', 'aktiv'),
(4, 'Dardan', 'Hoxha', 'dardan', 'dardan.hoxha@email.com', '2026-02-20', 'Peja', 'aktiv'),
(5, 'Elona', 'Morina', 'elona', 'elona.morina@email.com', '2026-03-08', 'Prishtina', 'aktiv'),
(6, 'Fisnik', 'Shala', 'fisnik', 'fisnik.shala@email.com', '2026-03-15', 'Gjakova', 'aktiv'),
(7, 'Genta', 'Kelmendi', 'genta', 'genta.kelmendi@email.com', '2026-04-01', 'Ferizaj', 'aktiv'),
(8, 'Ilir', 'Bytyqi', 'ilir', 'ilir.bytyqi@email.com', '2026-04-18', 'Gjilan', 'aktiv'),
(9, 'Jeta', 'Rama', 'jeta', 'jeta.rama@email.com', '2026-05-02', 'Mitrovica', 'aktiv'),
(10, 'Kreshnik', 'Zeka', 'kreshnik', 'kreshnik.zeka@email.com', '2026-05-20', 'Prishtina', 'aktiv'),
(11, 'Liridona', 'Avdiu', 'liridona', 'liridona.avdiu@email.com', '2026-06-10', 'Peja', 'joaktiv'),
(12, 'Mentor', 'Hasani', 'mentor', 'mentor.hasani@email.com', '2026-06-25', 'Prizren', 'aktiv');


-- =========================================
-- 2. BISEDA
-- =========================================

INSERT INTO Biseda
(CID, Titulli, Lloji, Data_Krijimit, UID_Krijuesi)
VALUES
(1, 'Projekti DB', 'grup', '2026-09-01', 1),
(2, 'Ekipi Web', 'grup', '2026-09-05', 3),
(3, 'Futbolli te Shtunen', 'grup', '2026-09-10', 4),
(4, 'Familja', 'grup', '2026-09-12', 6),
(5, 'Ana - Arber', 'private', '2026-09-15', 1),
(6, 'Blerina - Dardan', 'private', '2026-09-18', 3),
(7, 'Elona - Fisnik', 'private', '2026-09-20', 5),
(8, 'Genta - Ilir', 'private', '2026-09-22', 7),
(9, 'Mesimi Matematike', 'grup', '2026-09-25', 9),
(10, 'Kreshnik - Mentor', 'private', '2026-09-28', 10);


-- =========================================
-- 3. ANETARI_BISEDES
-- =========================================

INSERT INTO Anetari_Bisedes
(CID, UID, Roli, Data_Bashkimit, Statusi_Njoftimeve)
VALUES
(1, 1, 'admin', '2026-09-01', 'aktiv'),
(1, 2, 'anetar', '2026-09-01', 'aktiv'),
(1, 3, 'anetar', '2026-09-02', 'aktiv'),
(1, 5, 'anetar', '2026-09-02', 'heshtur'),
(1, 7, 'anetar', '2026-09-03', 'aktiv'),
(2, 3, 'admin', '2026-09-05', 'aktiv'),
(2, 1, 'anetar', '2026-09-05', 'aktiv'),
(2, 4, 'anetar', '2026-09-06', 'aktiv'),
(2, 8, 'anetar', '2026-09-06', 'heshtur'),
(3, 4, 'admin', '2026-09-10', 'aktiv'),
(3, 6, 'anetar', '2026-09-10', 'aktiv'),
(3, 10, 'anetar', '2026-09-11', 'aktiv'),
(3, 12, 'anetar', '2026-09-11', 'aktiv'),
(4, 6, 'admin', '2026-09-12', 'aktiv'),
(4, 7, 'anetar', '2026-09-12', 'aktiv'),
(4, 9, 'anetar', '2026-09-13', 'heshtur'),
(5, 1, 'anetar', '2026-09-15', 'aktiv'),
(5, 2, 'anetar', '2026-09-15', 'aktiv'),
(6, 3, 'anetar', '2026-09-18', 'aktiv'),
(6, 4, 'anetar', '2026-09-18', 'aktiv'),
(7, 5, 'anetar', '2026-09-20', 'aktiv'),
(7, 6, 'anetar', '2026-09-20', 'aktiv'),
(8, 7, 'anetar', '2026-09-22', 'aktiv'),
(8, 8, 'anetar', '2026-09-22', 'aktiv'),
(9, 9, 'admin', '2026-09-25', 'aktiv'),
(9, 10, 'anetar', '2026-09-25', 'aktiv'),
(9, 11, 'anetar', '2026-09-26', 'heshtur'),
(9, 1, 'anetar', '2026-09-26', 'aktiv'),
(10, 10, 'anetar', '2026-09-28', 'aktiv'),
(10, 12, 'anetar', '2026-09-28', 'aktiv');


-- =========================================
-- 4. MESAZHI
-- =========================================

INSERT INTO Mesazhi
(MID, CID, UID_Derguesi, Permbajtja, Koha_Dergimit, Lloji, Statusi)
VALUES
(1, 1, 1, 'Pershendetje, sot fillojme me skemen', '2026-11-01 10:00:00', 'tekst', 'lexuar'),
(2, 1, 2, 'Une marr tabelat Perdoruesi dhe Biseda', '2026-11-01 10:05:00', 'tekst', 'lexuar'),
(3, 1, 3, 'Po e dergoj diagramin', '2026-11-01 10:10:00', 'imazh', 'lexuar'),
(4, 1, 5, 'Ok, une e bej algjebren', '2026-11-01 10:20:00', 'tekst', 'lexuar'),
(5, 2, 1, 'Dizajni i faqes eshte gati', '2026-11-02 14:00:00', 'tekst', 'lexuar'),
(6, 2, 3, 'Shiko dokumentin', '2026-11-02 14:15:00', 'dokument', 'lexuar'),
(7, 2, 4, 'Super!', '2026-11-02 14:30:00', 'tekst', 'derguar'),
(8, 3, 4, 'Ndeshja ne ora 10', '2026-11-05 18:00:00', 'tekst', 'lexuar'),
(9, 3, 6, 'Une vij', '2026-11-05 18:10:00', 'tekst', 'lexuar'),
(10, 4, 6, 'Darka ne ora 8', '2026-11-06 12:00:00', 'tekst', 'lexuar'),
(11, 5, 1, 'A takohemi neser?', '2026-11-07 09:00:00', 'tekst', 'lexuar'),
(12, 5, 2, 'Po, ne ora 12', '2026-11-07 09:30:00', 'tekst', 'derguar'),
(13, 6, 3, 'Te dergova fotot', '2026-11-08 16:00:00', 'imazh', 'lexuar'),
(14, 9, 9, 'Detyra per te enjten', '2026-11-10 11:00:00', 'dokument', 'lexuar'),
(15, 9, 1, 'Faleminderit!', '2026-11-10 11:15:00', 'tekst', 'derguar'),
(16, 7, 5, 'Ku je?', '2026-11-12 20:00:00', 'tekst', 'derguar');


-- =========================================
-- 5. REAGIMI
-- =========================================

INSERT INTO Reagimi
(RID, MID, UID, Emoji, Koha_Reagimit)
VALUES
(1, 1, 2, 'Zemer', '2026-11-01 10:02:00'),
(2, 1, 3, 'Zemer', '2026-11-01 10:03:00'),
(3, 1, 5, 'Pelqim', '2026-11-01 10:04:00'),
(4, 2, 1, 'Pelqim', '2026-11-01 10:06:00'),
(5, 5, 4, 'Zemer', '2026-11-02 14:05:00'),
(6, 6, 8, 'Pelqim', '2026-11-02 14:20:00'),
(7, 8, 6, 'Qeshje', '2026-11-05 18:05:00'),
(8, 10, 7, 'Zemer', '2026-11-06 12:10:00'),
(9, 13, 4, 'Pelqim', '2026-11-08 16:10:00'),
(10, 14, 10, 'Qeshje', '2026-11-10 11:05:00'),
(11, 1, 7, 'Zemer', '2026-11-01 10:08:00');


-- =========================================
-- 6. BASHKENGJITJA
-- =========================================

INSERT INTO Bashkengjitja
(BID, MID, Emri_File, URL, Tipi, Madhesia, Koha_Dergimit)
VALUES
(1, 3, 'diagrami_er.png', '/uploads/diagrami_er.png', 'png', 420, '2026-11-01 10:10:00'),
(2, 3, 'skema.png', '/uploads/skema.png', 'png', 380, '2026-11-01 10:10:00'),
(3, 6, 'specifikimi.pdf', '/uploads/specifikimi.pdf', 'pdf', 1250, '2026-11-02 14:15:00'),
(4, 6, 'shenime.docx', '/uploads/shenime.docx', 'docx', 230, '2026-11-02 14:15:00'),
(5, 6, 'template.xlsx', '/uploads/template.xlsx', 'xlsx', 95, '2026-11-02 14:15:00'),
(6, 13, 'foto1.jpg', '/uploads/foto1.jpg', 'jpg', 850, '2026-11-08 16:00:00'),
(7, 13, 'foto2.jpg', '/uploads/foto2.jpg', 'jpg', 910, '2026-11-08 16:00:00'),
(8, 13, 'foto3.jpg', '/uploads/foto3.jpg', 'jpg', 760, '2026-11-08 16:00:00'),
(9, 14, 'detyra.pdf', '/uploads/detyra.pdf', 'pdf', 540, '2026-11-10 11:00:00'),
(10, 14, 'ushtrimet.pdf', '/uploads/ushtrimet.pdf', 'pdf', 610, '2026-11-10 11:00:00');


-- =========================================
-- 7. LEXIMI_MESAZHIT
-- =========================================

INSERT INTO Leximi_Mesazhit
(MID, UID, Koha_Leximit)
VALUES
(1, 2, '2026-11-01 10:01:00'),
(1, 3, '2026-11-01 10:02:00'),
(1, 5, '2026-11-01 10:04:00'),
(2, 1, '2026-11-01 10:06:00'),
(3, 1, '2026-11-01 10:12:00'),
(4, 1, '2026-11-01 10:21:00'),
(5, 3, '2026-11-02 14:01:00'),
(6, 1, '2026-11-02 14:16:00'),
(8, 6, '2026-11-05 18:02:00'),
(11, 2, '2026-11-07 09:10:00'),
(13, 4, '2026-11-08 16:05:00'),
(14, 1, '2026-11-10 11:02:00');
