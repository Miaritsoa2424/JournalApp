-- =========================
-- ROLES
-- =========================
INSERT INTO role (id, libelle, rang) VALUES
(1, 'visiteur', 1),
(2, 'abonne', 2),
(3, 'auteur', 3),
(4, 'administrateur', 4);

-- =========================
-- STATUTS
-- =========================
INSERT INTO statut (id, nom, rang, role_min) VALUES
(1, 'brouillon', 1, 3),
(2, 'valide', 2, 3),
(3, 'publie', 3, 3),
(4, 'supprime', 4, 3);

-- =========================
-- AUTEURS
-- =========================
INSERT INTO auteur (id, nom, bio) VALUES
(1, 'Ali Reza', 'Analyste geopolitique du Moyen-Orient'),
(2, 'Sara Mahmoudi', 'Journaliste independante'),
(3, 'Jean Dupont', 'Chercheur en relations internationales'),
(4, 'Fatemeh Karimi', 'Experte Iran-Occident');

-- =========================
-- CATEGORIES
-- =========================
INSERT INTO categorie (id, nom) VALUES
(1, 'Geopolitique'),
(2, 'Conflits'),
(3, 'Economie'),
(4, 'Societe');

-- =========================
-- UTILISATEURS
-- =========================
INSERT INTO utilisateur (id, nom, email, mot_de_passe, id_role_id) VALUES
(1, 'Admin', 'admin@mail.com', 'pwd', 4),
(2, 'Auteur1', 'auteur1@mail.com', 'pwd', 3),
(3, 'Auteur2', 'auteur2@mail.com', 'pwd', 3),
(4, 'Abonne', 'abonne@mail.com', 'pwd', 2);

-- =========================
-- ARTICLES (LONG FORMAT HTML)
-- =========================
INSERT INTO articles 
(id, titre, slug, date_publication, meta_description, contenu_html, categorie_id, auteur_id)
VALUES

(1, 'Tensions entre l Iran et les puissances occidentales', 'tensions-iran-occident', NOW(),
'Analyse des tensions diplomatiques entre l Iran et l Occident',
'<h1>Tensions entre l Iran et l Occident</h1>
<p>Depuis plusieurs annees, les relations entre l Iran et les puissances occidentales connaissent une deterioration progressive. Les sanctions economiques, les tensions militaires et les divergences ideologiques alimentent une situation fragile.</p>
<h2>Origine des tensions</h2>
<p>Les tensions remontent a plusieurs decennies, notamment apres la revolution iranienne. L Iran a progressivement adopte une posture de resistance face a l influence occidentale.</p>
<h2>Situation actuelle</h2>
<p>Aujourd hui, les discussions diplomatiques restent fragiles. Les sanctions economiques continuent de peser sur la population tandis que les dirigeants maintiennent une position ferme.</p>
<h2>Perspectives</h2>
<p>Les experts estiment que la situation pourrait evoluer selon les changements politiques internes et internationaux.</p>',
1, 1),

(2, 'Sanctions economiques et impact sur la population iranienne', 'sanctions-iran', NOW(),
'Impact des sanctions economiques en Iran',
'<h1>Sanctions economiques en Iran</h1>
<p>Les sanctions imposees par plusieurs pays ont profondement affecte l economie iranienne. L inflation et le chomage ont fortement augmente.</p>
<h2>Effets directs</h2>
<p>La monnaie nationale a perdu de sa valeur, rendant les importations plus couteuses.</p>
<h2>Vie quotidienne</h2>
<p>Les citoyens font face a des difficultes accrues pour acceder aux produits de base.</p>
<h2>Reactions politiques</h2>
<p>Le gouvernement iranien cherche a contourner ces sanctions en developpant des partenariats alternatifs.</p>',
3, 2),

(3, 'Le role strategique de l Iran au Moyen Orient', 'iran-moyen-orient', NOW(),
'Influence regionale de l Iran',
'<h1>Influence regionale de l Iran</h1>
<p>L Iran joue un role central dans plusieurs conflits regionaux. Sa presence en Syrie et son soutien a divers groupes en font un acteur incontournable.</p>
<h2>Alliances</h2>
<p>L Iran entretient des relations etroites avec certains pays et groupes strategiques.</p>
<h2>Conflits</h2>
<p>Son implication dans des zones de guerre renforce son influence mais augmente aussi les tensions.</p>
<h2>Geopolitique</h2>
<p>La position de l Iran est a la fois strategique et controversee.</p>',
1, 3),

(4, 'La crise nucleaire iranienne', 'crise-nucleaire-iran', NOW(),
'Programme nucleaire iranien et tensions internationales',
'<h1>Crise nucleaire iranienne</h1>
<p>Le programme nucleaire iranien est au coeur des tensions internationales. Plusieurs pays accusent l Iran de vouloir developper l arme nucleaire.</p>
<h2>Accords internationaux</h2>
<p>Des accords ont ete signes mais leur application reste incertaine.</p>
<h2>Risques</h2>
<p>Une escalation pourrait mener a un conflit majeur.</p>
<h2>Solutions</h2>
<p>La diplomatie reste la principale voie de resolution.</p>',
2, 1),

(5, 'Manifestations et tensions internes en Iran', 'manifestations-iran', NOW(),
'Situation sociale en Iran',
'<h1>Manifestations en Iran</h1>
<p>Des mouvements de protestation ont emerge dans plusieurs villes iraniennes. Les revendications concernent la situation economique et les libertes individuelles.</p>
<h2>Origines</h2>
<p>Les difficultes economiques sont un facteur majeur.</p>
<h2>Repression</h2>
<p>Les autorites ont reagi avec fermete.</p>
<h2>Evolution</h2>
<p>La situation reste instable.</p>',
4, 2),

(6, 'Relations strategiques entre l Iran et la Chine', 'iran-chine', NOW(),
'Partenariat Iran Chine',
'<h1>Iran et Chine</h1>
<p>La cooperation entre l Iran et la Chine s est renforcee ces dernieres annees.</p>
<h2>Economie</h2>
<p>Des investissements importants ont ete realises.</p>
<h2>Geopolitique</h2>
<p>Cette alliance permet a l Iran de contourner certaines sanctions.</p>',
1, 4),

(7, 'Le petrole iranien dans le marche mondial', 'iran-petrole', NOW(),
'Role du petrole iranien',
'<h1>Petrole iranien</h1>
<p>Le petrole reste une ressource essentielle pour l Iran.</p>
<h2>Exportations</h2>
<p>Les sanctions limitent les exportations.</p>
<h2>Impact mondial</h2>
<p>Le marche mondial est influence par ces fluctuations.</p>',
3, 3),

(8, 'Iran et Russie : une alliance strategique', 'iran-russie', NOW(),
'Alliance geopolitique Iran Russie',
'<h1>Iran et Russie</h1>
<p>L Iran et la Russie collaborent sur plusieurs dossiers internationaux.</p>
<h2>Militaire</h2>
<p>Une cooperation militaire existe.</p>
<h2>Politique</h2>
<p>Les deux pays partagent des interets communs.</p>',
1, 4),

(9, 'Cyber guerre et strategie iranienne', 'cyber-iran', NULL,
'Cyber strategie iranienne',
'<h1>Cyber guerre iranienne</h1>
<p>L Iran developpe des capacites importantes en cyber defense.</p>
<h2>Operations</h2>
<p>Plusieurs attaques ont ete attribuees a des groupes lies a l Iran.</p>',
2, 1),

(10, 'Quel avenir geopolitique pour l Iran ?', 'avenir-iran', NULL,
'Avenir geopolitique de l Iran',
'<h1>Avenir de l Iran</h1>
<p>L avenir geopolitique de l Iran depend de nombreux facteurs internes et externes.</p>
<h2>Defis</h2>
<p>Sanctions, tensions et economie.</p>
<h2>Opportunites</h2>
<p>Alliances et ressources naturelles.</p>',
1, 2);

-- =========================
-- STATUT ARTICLES
-- =========================
INSERT INTO statut_article (id, date_statut, utilisateur_id, id_1, id_article_id) VALUES
(1, NOW(), 2, 1, 1),(2, NOW(), 2, 2, 1),(3, NOW(), 1, 3, 1),
(4, NOW(), 3, 1, 2),(5, NOW(), 3, 2, 2),(6, NOW(), 1, 3, 2),
(7, NOW(), 2, 1, 3),(8, NOW(), 2, 2, 3),
(9, NOW(), 2, 1, 4),(10, NOW(), 1, 3, 4),
(11, NOW(), 2, 1, 5),(12, NOW(), 1, 4, 5),
(13, NOW(), 3, 1, 6),(14, NOW(), 1, 3, 6),
(15, NOW(), 3, 1, 7),(16, NOW(), 3, 2, 7),
(17, NOW(), 2, 1, 8),(18, NOW(), 1, 3, 8),
(19, NOW(), 2, 1, 9),
(20, NOW(), 3, 1, 10);

-- =========================
-- COMMENTAIRES
-- =========================
INSERT INTO commentaire (id, contenu, article_id, utilisateur_id) VALUES
(1, 'Analyse tres pertinente', 1, 4),
(2, 'Sujet interessant', 2, 4),
(3, 'Bon article', 4, 4);

-- =========================
-- LIKES
-- =========================
INSERT INTO article_like (id, article_id, utilisateur_id) VALUES
(1, 1, 4),
(2, 2, 4),
(3, 4, 4);

-- =========================
-- MEDIA
-- =========================
INSERT INTO media (id, url, article_id) VALUES
(1, '/img/iran1.jpg', 1),
(2, '/img/iran2.jpg', 2),
(3, '/img/iran3.jpg', 3);