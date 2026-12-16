CREATE DATABASE messaging_app;
USE messaging_app;

CREATE TABLE Perdoruesi (
    UID               INT PRIMARY KEY AUTO_INCREMENT,
    Emri              VARCHAR(50)  NOT NULL,
    Mbiemri           VARCHAR(50)  NOT NULL,
    Username          VARCHAR(30)  UNIQUE NOT NULL ,
    Email             VARCHAR(100) UNIQUE NOT NULL,
    Data_Regjistrimit DATE         NOT NULL,
    Qyteti            VARCHAR(50)  NULL,
    Statusi           VARCHAR(10)  NOT NULL DEFAULT 'aktiv' CHECK (Statusi IN ('aktiv', 'joaktiv'))
);

CREATE TABLE Biseda (
    CID           INT PRIMARY KEY AUTO_INCREMENT,
    Titulli       VARCHAR(100) NOT NULL,
    Lloji         VARCHAR(10)  NOT NULL CHECK (Lloji IN ('private', 'grup')),
    Data_Krijimit DATE         NOT NULL,
    UID_Krijuesi  INT NOT NULL,
    Arkivuar      TINYINT(1)   NOT NULL DEFAULT 0 CHECK (Arkivuar IN (0, 1)),
    CONSTRAINT fk_biseda_krijuesi FOREIGN KEY (UID_Krijuesi)
        REFERENCES Perdoruesi (UID) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Anetari_Bisedes (
    CID                INT NOT NULL,
    UID                INT NOT NULL,
    Roli               VARCHAR(10)  NOT NULL DEFAULT 'anetar' CHECK (Roli IN ('admin', 'anetar')),
    Data_Bashkimit     DATE         NOT NULL,
    Statusi_Njoftimeve VARCHAR(10)  NOT NULL DEFAULT 'aktiv'  CHECK (Statusi_Njoftimeve IN ('aktiv', 'heshtur')),
    PRIMARY KEY (CID, UID),
    CONSTRAINT fk_anetari_biseda FOREIGN KEY (CID)
        REFERENCES Biseda (CID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_anetari_perdoruesi FOREIGN KEY (UID)
        REFERENCES Perdoruesi (UID) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Mesazhi (
    MID           INT PRIMARY KEY AUTO_INCREMENT,
    CID           INT NOT NULL,
    UID_Derguesi  INT NOT NULL,
    Permbajtja    TEXT         NOT NULL,
    Koha_Dergimit DATETIME     NOT NULL,
    Lloji         VARCHAR(10)  NOT NULL DEFAULT 'tekst'   CHECK (Lloji IN ('tekst', 'imazh', 'dokument')),
    Statusi       VARCHAR(10)  NOT NULL DEFAULT 'derguar' CHECK (Statusi IN ('derguar', 'lexuar')),
    Fshire        TINYINT(1)   NOT NULL DEFAULT 0         CHECK (Fshire IN (0, 1)),
    CONSTRAINT fk_mesazhi_anetari FOREIGN KEY (CID, UID_Derguesi)
        REFERENCES Anetari_Bisedes (CID, UID) ON UPDATE CASCADE ON DELETE RESTRICT,
    INDEX idx_mesazhi_koha (Koha_Dergimit),
    INDEX idx_mesazhi_derguesi (UID_Derguesi)
);

CREATE TABLE Reagimi (
    RID           INT PRIMARY KEY AUTO_INCREMENT,
    MID           INT NOT NULL,
    UID           INT NOT NULL,
    Emoji         VARCHAR(20)  NOT NULL,
    Koha_Reagimit DATETIME     NOT NULL,
    CONSTRAINT fk_reagimi_mesazhi FOREIGN KEY (MID)
        REFERENCES Mesazhi (MID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_reagimi_perdoruesi FOREIGN KEY (UID)
        REFERENCES Perdoruesi (UID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT uq_reagimi UNIQUE (MID, UID, Emoji)
);

CREATE TABLE Bashkengjitja (
    BID           INT PRIMARY KEY AUTO_INCREMENT,
    MID           INT NOT NULL,
    Emri_File     VARCHAR(150) NOT NULL,
    URL           VARCHAR(255) NOT NULL,
    Tipi          VARCHAR(20)  NOT NULL,
    Madhesia      DECIMAL(10,2) NOT NULL COMMENT 'ne KB' CHECK (Madhesia > 0),
    Koha_Dergimit DATETIME     NOT NULL,
    CONSTRAINT fk_bashkengjitja_mesazhi FOREIGN KEY (MID)
        REFERENCES Mesazhi (MID) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Leximi_Mesazhit (
    MID          INT NOT NULL,
    UID          INT NOT NULL,
    Koha_Leximit DATETIME NOT NULL,
    PRIMARY KEY (MID, UID),
    CONSTRAINT fk_leximi_mesazhi FOREIGN KEY (MID)
        REFERENCES Mesazhi (MID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_leximi_perdoruesi FOREIGN KEY (UID)
        REFERENCES Perdoruesi (UID) ON UPDATE CASCADE ON DELETE CASCADE
);