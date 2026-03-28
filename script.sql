CREATE TABLE auteur(
   id COUNTER,
   nom VARCHAR(100) NOT NULL,
   bio TEXT,
   PRIMARY KEY(id)
);

CREATE TABLE categorie(
   id COUNTER,
   nom VARCHAR(100) NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(nom)
);

CREATE TABLE statut(
   id COUNTER,
   nom VARCHAR(50) NOT NULL,
   rang INT NOT NULL,
   role_min INT NOT NULL,
   PRIMARY KEY(id)
);

CREATE TABLE role(
   id COUNTER,
   libelle VARCHAR(50),
   rang INT,
   PRIMARY KEY(id)
);

CREATE TABLE utilisateur(
   id COUNTER,
   nom VARCHAR(100),
   email VARCHAR(150) NOT NULL,
   mot_de_passe TEXT NOT NULL,
   date_creation DATETIME DEFAULT CURRENT_TIMESTAMP,
   id_role_id INT NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(email),
   FOREIGN KEY(id_role_id) REFERENCES role(id)
);

CREATE TABLE articles(
   id COUNTER,
   titre VARCHAR(255) NOT NULL,
   slug VARCHAR(255) NOT NULL,
   date_creation DATETIME DEFAULT CURRENT_TIMESTAMP,
   date_publication DATETIME,
   meta_description TEXT,
   contenu_html TEXT NOT NULL,
   categorie_id INT NOT NULL,
   auteur_id INT NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(slug),
   FOREIGN KEY(categorie_id) REFERENCES categorie(id),
   FOREIGN KEY(auteur_id) REFERENCES auteur(id)
);

CREATE TABLE media(
   id COUNTER,
   url TEXT NOT NULL,
   article_id INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(article_id) REFERENCES articles(id)
);

CREATE TABLE article_like(
   id COUNTER,
   article_id INT NOT NULL,
   utilisateur_id INT NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(utilisateur_id, article_id),
   FOREIGN KEY(article_id) REFERENCES articles(id),
   FOREIGN KEY(utilisateur_id) REFERENCES utilisateur(id)
);

CREATE TABLE statut_article(
   id COUNTER,
   date_statut DATETIME NOT NULL,
   utilisateur_id INT NOT NULL,
   id_1 INT NOT NULL,
   id_article_id INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(utilisateur_id) REFERENCES utilisateur(id),
   FOREIGN KEY(id_1) REFERENCES statut(id),
   FOREIGN KEY(id_article_id) REFERENCES articles(id)
);

CREATE TABLE commentaire(
   id COUNTER,
   contenu TEXT NOT NULL,
   date_commentaire DATETIME DEFAULT CURRENT_TIMESTAMP,
   article_id INT NOT NULL,
   utilisateur_id INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(article_id) REFERENCES articles(id),
   FOREIGN KEY(utilisateur_id) REFERENCES utilisateur(id)
);
