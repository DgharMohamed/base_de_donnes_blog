
drop database if exists blog_db;
create database blog_db;
use blog_db;
CREATE TABLE utilisateur (
    id_utilisateur INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    d_naissance date not null
    
)COMMENT = 'Table de utilisateur';

CREATE TABLE categorie (
    id_categorie INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(30) NOT NULL
    
)COMMENT = 'Table de categorie';

CREATE TABLE article (
    id_article INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(50) NOT NULL,
    contenu TEXT NOT NULL,
    date_pub DATE NOT NULL,
    statu ENUM('publier', 'draft'), 
    id_utilisateur INT,
    id_categorie INT,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie)
    
)COMMENT = 'Table de artlicle';

CREATE TABLE commentaire (
    id_commentaire INT PRIMARY KEY AUTO_INCREMENT,
    contenu TEXT NOT NULL,
    date_pub DATE,
    id_utilisateur INT,
    id_article INT, 
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    FOREIGN KEY (id_article) REFERENCES article(id_article)
    
)COMMENT = 'Table de commentaire';


CREATE INDEX idx_email ON utilisateur (email);
CREATE INDEX idx_utilisateur ON article (id_utilisateur);
CREATE INDEX idx_article ON commentaire (id_article);

INSERT INTO utilisateur (nom, email, d_naissance) VALUES
('Mohamed', 'mohamed@gmail.com', '2003-02-15'),
('Amina', 'amina@gmail.com', '2004-05-20'),
('Youssef', 'youssef@gmail.com', '2003-11-08');

INSERT INTO categorie (nom) VALUES
('Technologie'),
('Santé'),
('Voyage');

INSERT INTO article (titre, contenu, date_pub, id_utilisateur) VALUES
('Premier Article', 'Ceci est le contenu du premier article.', '2024-01-10', 1),
('Deuxieme Article', 'Ceci est le contenu du deuxieme article.', '2024-02-15', 2),
('Troisieme Article', 'Ceci est le contenu du troisieme article.', '2024-03-20', 1);

INSERT INTO commentaire (contenu, date_pub, id_utilisateur, id_article) VALUES
('Excellent article!', '2024-01-11', 1, 1),
('Merci pour ces informations.', '2024-02-16', 2, 2),
('bien article', '2024-03-21', 3, 3);
