# Banque de Questions SQL
sql_questions <- list(
  list(
    id = "sql_01", question = "Quelle clause filtre les resultats APRES un GROUP BY ?",
    code = NULL,
    choices = c("WHERE", "HAVING", "FILTER", "ORDER BY"),
    correct = 2,
    explanation = "WHERE filtre avant le GROUP BY, HAVING filtre apres l'agregation.",
    difficulty = "facile", theme = "SQL"
  ),
  list(
    id = "sql_02", question = "Quel type de JOIN retourne toutes les lignes de la table de gauche ?",
    code = NULL,
    choices = c("INNER JOIN", "LEFT JOIN", "RIGHT JOIN", "CROSS JOIN"),
    correct = 2,
    explanation = "LEFT JOIN retourne toutes les lignes de la table gauche, avec NULL si pas de correspondance a droite.",
    difficulty = "facile", theme = "SQL"
  ),
  list(
    id = "sql_03", question = "Que retourne cette requete ?",
    code = "SELECT COUNT(*) FROM employes WHERE salaire > 50000 AND departement = 'IT';",
    choices = c("La liste des employes IT", "Le nombre d'employes IT gagnant plus de 50000", "Le salaire moyen du dept IT", "Erreur de syntaxe"),
    correct = 2,
    explanation = "COUNT(*) compte les lignes. Les filtres WHERE selectionnent les employes IT avec salaire > 50000.",
    difficulty = "facile", theme = "SQL"
  ),
  list(
    id = "sql_04", question = "Quelle est la difference entre DELETE et TRUNCATE ?",
    code = NULL,
    choices = c("Aucune difference", "DELETE peut avoir un WHERE, TRUNCATE supprime tout et est plus rapide", "TRUNCATE est transactionnel, pas DELETE", "DELETE supprime la table, TRUNCATE les donnees"),
    correct = 2,
    explanation = "DELETE supprime ligne par ligne (avec WHERE possible). TRUNCATE vide la table entiere, plus rapide, reset l'auto-increment.",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_05", question = "Que fait cette requete ?",
    code = "SELECT departement, AVG(salaire) as moy\nFROM employes\nGROUP BY departement\nHAVING AVG(salaire) > 40000\nORDER BY moy DESC;",
    choices = c("Liste tous les employes", "Affiche le salaire moyen par dept si > 40000, trie decroissant", "Erreur: moy pas reconnu dans HAVING", "Augmente les salaires"),
    correct = 2,
    explanation = "GROUP BY regroupe par dept, AVG calcule la moyenne, HAVING filtre > 40000, ORDER BY DESC trie.",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_06", question = "Quel mot-cle elimine les doublons dans un SELECT ?",
    code = NULL,
    choices = c("UNIQUE", "DISTINCT", "DIFFERENT", "NO_DUPLICATE"),
    correct = 2,
    explanation = "SELECT DISTINCT supprime les lignes en double dans le resultat.",
    difficulty = "facile", theme = "SQL"
  ),
  list(
    id = "sql_07", question = "Que signifie ACID dans le contexte des bases de donnees ?",
    code = NULL,
    choices = c("Add, Create, Insert, Delete", "Atomicity, Consistency, Isolation, Durability", "Access, Control, Identity, Data", "Automatic, Computed, Indexed, Distributed"),
    correct = 2,
    explanation = "ACID garantit la fiabilite des transactions: Atomicite, Coherence, Isolation, Durabilite.",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_08", question = "Que retourne cette sous-requete ?",
    code = "SELECT nom FROM employes\nWHERE salaire > (SELECT AVG(salaire) FROM employes);",
    choices = c("Tous les employes", "Les employes au-dessus du salaire moyen", "Le salaire moyen", "Erreur: sous-requete interdite dans WHERE"),
    correct = 2,
    explanation = "La sous-requete calcule le salaire moyen, puis la requete principale selectionne ceux au-dessus.",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_09", question = "Quel type de contrainte assure l'unicite et la non-nullite ?",
    code = NULL,
    choices = c("UNIQUE", "NOT NULL", "PRIMARY KEY", "FOREIGN KEY"),
    correct = 3,
    explanation = "PRIMARY KEY = UNIQUE + NOT NULL. Elle identifie chaque ligne de maniere unique.",
    difficulty = "facile", theme = "SQL"
  ),
  list(
    id = "sql_10", question = "Que fait COALESCE en SQL ?",
    code = "SELECT COALESCE(telephone, email, 'N/A') FROM contacts;",
    choices = c("Concatene les colonnes", "Retourne la premiere valeur non-NULL", "Verifie si toutes sont NULL", "Convertit en majuscules"),
    correct = 2,
    explanation = "COALESCE retourne la premiere valeur non-NULL parmi ses arguments.",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_11", question = "Quelle est la difference entre UNION et UNION ALL ?",
    code = NULL,
    choices = c("Aucune difference", "UNION supprime les doublons, UNION ALL les conserve", "UNION ALL est plus lent", "UNION ne marche qu'avec 2 tables"),
    correct = 2,
    explanation = "UNION fusionne et supprime les doublons (plus lent). UNION ALL conserve tout.",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_12", question = "Que fait cette window function ?",
    code = "SELECT nom, salaire,\n  RANK() OVER (ORDER BY salaire DESC) as rang\nFROM employes;",
    choices = c("Trie les employes", "Attribue un rang base sur le salaire decroissant", "Calcule le salaire cumule", "Erreur de syntaxe"),
    correct = 2,
    explanation = "RANK() OVER() attribue un rang. Les salaires egaux ont le meme rang avec des sauts.",
    difficulty = "difficile", theme = "SQL"
  ),
  list(
    id = "sql_13", question = "Quel type d'index est cree automatiquement sur une PRIMARY KEY ?",
    code = NULL,
    choices = c("Index hash", "Index clustered (groupe)", "Aucun index", "Index partiel"),
    correct = 2,
    explanation = "Un index clustered est automatiquement cree sur la PRIMARY KEY. Les donnees sont physiquement triees.",
    difficulty = "difficile", theme = "SQL"
  ),
  list(
    id = "sql_14", question = "Que retourne cette requete ?",
    code = "SELECT * FROM commandes\nWHERE date_commande BETWEEN '2024-01-01' AND '2024-12-31';",
    choices = c("Les commandes de 2024 (bornes incluses)", "Les commandes avant 2024", "Erreur: BETWEEN pas pour les dates", "Les commandes sauf 2024"),
    correct = 1,
    explanation = "BETWEEN est inclusif pour les deux bornes. Retourne les commandes du 1er jan au 31 dec 2024.",
    difficulty = "facile", theme = "SQL"
  ),
  list(
    id = "sql_15", question = "Quelle commande ajoute une colonne a une table existante ?",
    code = NULL,
    choices = c("INSERT COLUMN", "ALTER TABLE ... ADD COLUMN", "UPDATE TABLE ... ADD", "MODIFY TABLE"),
    correct = 2,
    explanation = "ALTER TABLE nom_table ADD COLUMN nom_colonne type; ajoute une nouvelle colonne.",
    difficulty = "facile", theme = "SQL"
  ),
  list(
    id = "sql_16", question = "Que fait la clause CASE dans un SELECT ?",
    code = "SELECT nom,\n  CASE WHEN salaire > 60000 THEN 'Senior'\n       WHEN salaire > 30000 THEN 'Junior'\n       ELSE 'Stagiaire' END as niveau\nFROM employes;",
    choices = c("Filtre les resultats", "Cree une colonne conditionnelle", "Trie les resultats", "Modifie les salaires"),
    correct = 2,
    explanation = "CASE WHEN permet de creer une valeur conditionnelle, comme un if/else pour chaque ligne.",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_17", question = "Que fait un SELF JOIN ?",
    code = NULL,
    choices = c("Joint une table avec elle-meme", "Joint toutes les tables de la BDD", "Cree une copie de la table", "Joint sans condition"),
    correct = 1,
    explanation = "Un SELF JOIN joint une table avec elle-meme, utile pour les hierarchies (ex: employe/manager).",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_18", question = "Quel operateur verifie l'existence de lignes dans une sous-requete ?",
    code = NULL,
    choices = c("IN", "EXISTS", "ANY", "CONTAINS"),
    correct = 2,
    explanation = "EXISTS retourne TRUE si la sous-requete retourne au moins une ligne. Souvent plus performant que IN.",
    difficulty = "moyen", theme = "SQL"
  ),
  list(
    id = "sql_19", question = "Que signifie la 3e forme normale (3NF) ?",
    code = NULL,
    choices = c("Chaque table a 3 colonnes max", "Pas de dependance transitive entre colonnes non-cles", "3 index par table", "3 niveaux de sous-requetes max"),
    correct = 2,
    explanation = "3NF: aucun attribut non-cle ne depend transitivement de la cle primaire. Reduit la redondance.",
    difficulty = "difficile", theme = "SQL"
  ),
  list(
    id = "sql_20", question = "Que retourne cette requete avec GROUP_CONCAT / STRING_AGG ?",
    code = "SELECT departement, GROUP_CONCAT(nom ORDER BY nom SEPARATOR ', ')\nFROM employes GROUP BY departement;",
    choices = c("Le nombre d'employes par dept", "Les noms concatenes par dept", "Erreur de syntaxe", "Le premier nom par dept"),
    correct = 2,
    explanation = "GROUP_CONCAT (MySQL) / STRING_AGG (PostgreSQL) concatene les valeurs d'un groupe en une seule chaine.",
    difficulty = "difficile", theme = "SQL"
  )
)
