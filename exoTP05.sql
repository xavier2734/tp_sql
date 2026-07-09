# a. Listez les articles dans l’ordre alphabétique des désignations // cours page 43

SELECT * 
FROM article
ORDER BY designation ASC;

# b. Listez les articles dans l’ordre des prix du plus élevé au moins élevé // cours page 43

SELECT *
FROM article
ORDER BY prix DESC;

# c. Listez tous les articles qui sont des « boulons » et triez les résultats par ordre de prix ascendant // cours page 41 et 43

SELECT *
FROM article
WHERE designation LIKE '%boulon%'
ORDER BY prix ASC;

# d. Listez tous les articles dont la désignation contient le mot « sachet » // cours page 41

SELECT *
FROM article
WHERE designation LIKE '%sachet%';

# e. Listez tous les articles dont la désignation contient le mot « sachet » indépendamment de la casse ! // source https://sql.sh/fonctions/lower

SELECT *
FROM article
WHERE LOWER(designation) LIKE '%sachet%';

# f. Listez les articles avec les informations fournisseur correspondantes. Les résultats
# doivent être triées dans l’ordre alphabétique des fournisseurs et par article du prix le plus élevé au moins élevé.

SELECT article.*, fournisseur.*
FROM article
JOIN fournisseur
ON article.id_fou = fournisseur.id
ORDER BY fournisseur.nom ASC, article.prix DESC;

# g. Listez les articles de la société « Dubois & Fils »

SELECT article.*
FROM article
JOIN fournisseur
ON article.id_fou = fournisseur.id
WHERE fournisseur.nom = 'Dubois & Fils';

# h. Calculez la moyenne des prix des articles de la société « Dubois & Fils »  // cours page 52 et 53

SELECT SUM(article.prix) / COUNT(article.prix) AS moyenne_prix
FROM article
JOIN fournisseur
ON article.id_fou = fournisseur.id
WHERE fournisseur.nom = 'Dubois & Fils';

# i. Calculez la moyenne des prix des articles de chaque fournisseur  // cours page 52 et 53

SELECT fournisseur.nom,
SUM(article.prix) / COUNT(article.prix) AS moyenne_prix
FROM fournisseur
JOIN article
ON fournisseur.id = article.id_fou
GROUP BY fournisseur.nom;

# j. Sélectionnez tous les bons de commandes émis entre le 01/03/2019 et le 05/04/2019 à 12h00  // cours page 40

SELECT *
FROM bon
WHERE date_cmde BETWEEN '2019-03-01'
AND '2019-04-05 12:00:00';

# k. Sélectionnez les divers bons de commande qui contiennent des boulons
















