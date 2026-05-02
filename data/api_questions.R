# Banque de Questions API REST
api_questions <- list(
  list(
    id = "api_01", question = "Quel verbe HTTP est utilise pour recuperer une ressource ?",
    code = NULL,
    choices = c("POST", "GET", "PUT", "DELETE"),
    correct = 2,
    explanation = "GET recupere une ressource sans la modifier (idempotent et safe).",
    difficulty = "facile", theme = "API REST"
  ),
  list(
    id = "api_02", question = "Quel code HTTP indique qu'une ressource n'a pas ete trouvee ?",
    code = NULL,
    choices = c("200 OK", "400 Bad Request", "404 Not Found", "500 Internal Server Error"),
    correct = 3,
    explanation = "404 Not Found indique que le serveur n'a pas trouve la ressource demandee.",
    difficulty = "facile", theme = "API REST"
  ),
  list(
    id = "api_03", question = "Quelle est la difference entre PUT et PATCH ?",
    code = NULL,
    choices = c("Aucune difference", "PUT remplace entierement, PATCH modifie partiellement", "PATCH cree, PUT modifie", "PUT est idempotent, PATCH non"),
    correct = 2,
    explanation = "PUT remplace la ressource entiere. PATCH modifie uniquement les champs specifies.",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_04", question = "Que signifie REST ?",
    code = NULL,
    choices = c("Remote Execution Service Transfer", "Representational State Transfer", "Request-response Endpoint Standard Technology", "Resource Entity State Tracking"),
    correct = 2,
    explanation = "REST = Representational State Transfer, un style d'architecture pour les APIs web.",
    difficulty = "facile", theme = "API REST"
  ),
  list(
    id = "api_05", question = "Quel code HTTP indique une creation reussie ?",
    code = NULL,
    choices = c("200 OK", "201 Created", "204 No Content", "301 Moved Permanently"),
    correct = 2,
    explanation = "201 Created indique qu'une nouvelle ressource a ete creee avec succes (typiquement apres un POST).",
    difficulty = "facile", theme = "API REST"
  ),
  list(
    id = "api_06", question = "Qu'est-ce que l'idempotence dans le contexte REST ?",
    code = NULL,
    choices = c("L'API repond toujours en JSON", "Plusieurs appels identiques produisent le meme resultat", "L'API ne necessite pas d'authentification", "Les requetes sont chiffrees"),
    correct = 2,
    explanation = "Une methode idempotente produit le meme resultat meme appelee plusieurs fois. GET, PUT, DELETE sont idempotents. POST ne l'est pas.",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_07", question = "Quel header HTTP specifie le format des donnees envoyees ?",
    code = NULL,
    choices = c("Accept", "Content-Type", "Authorization", "X-Format"),
    correct = 2,
    explanation = "Content-Type indique le format du corps de la requete (ex: application/json, multipart/form-data).",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_08", question = "Qu'est-ce qu'un JWT (JSON Web Token) ?",
    code = NULL,
    choices = c("Un format de base de donnees", "Un token d'authentification encode en base64 avec signature", "Un type de requete HTTP", "Un framework JavaScript"),
    correct = 2,
    explanation = "JWT est un token signe compose de 3 parties (header.payload.signature) utilise pour l'authentification stateless.",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_09", question = "Quelle plage de codes HTTP indique une erreur cote client ?",
    code = NULL,
    choices = c("1xx", "2xx", "4xx", "5xx"),
    correct = 3,
    explanation = "4xx = erreurs client (400 Bad Request, 401 Unauthorized, 403 Forbidden, 404 Not Found). 5xx = erreurs serveur.",
    difficulty = "facile", theme = "API REST"
  ),
  list(
    id = "api_10", question = "Quelle est la bonne pratique pour versionner une API REST ?",
    code = NULL,
    choices = c("Pas besoin de versionner", "Inclure la version dans l'URL: /api/v1/users", "Changer le nom de domaine", "Ajouter la version dans le corps de la requete"),
    correct = 2,
    explanation = "Le versioning dans l'URL (/api/v1/) est la methode la plus courante et lisible. Alternatives: header Accept-Version.",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_11", question = "Que signifie le code HTTP 401 ?",
    code = NULL,
    choices = c("Requete mal formee", "Authentification requise / echouee", "Acces interdit meme authentifie", "Ressource non trouvee"),
    correct = 2,
    explanation = "401 Unauthorized = authentification requise ou invalide. 403 Forbidden = authentifie mais pas autorise.",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_12", question = "Quel principe REST dit que chaque requete doit contenir toutes les infos necessaires ?",
    code = NULL,
    choices = c("Cacheable", "Stateless (sans etat)", "Uniform Interface", "Layered System"),
    correct = 2,
    explanation = "Stateless: le serveur ne stocke aucun etat client. Chaque requete est autonome avec toutes les infos necessaires.",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_13", question = "Comment implementer la pagination dans une API REST ?",
    code = "GET /api/users?page=2&limit=20",
    choices = c("Tout envoyer et filtrer cote client", "Avec des query parameters (page, limit, offset)", "Creer un endpoint par page", "Utiliser POST pour paginer"),
    correct = 2,
    explanation = "La pagination utilise des query params: page/limit ou offset/limit. Le header Link indique les pages suivantes/precedentes.",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_14", question = "Quel header est utilise pour le rate limiting ?",
    code = NULL,
    choices = c("X-RateLimit-Limit", "Content-Length", "Cache-Control", "Authorization"),
    correct = 1,
    explanation = "X-RateLimit-Limit indique le nombre max de requetes. X-RateLimit-Remaining indique les requetes restantes.",
    difficulty = "difficile", theme = "API REST"
  ),
  list(
    id = "api_15", question = "Que signifie CORS dans le contexte des APIs ?",
    code = NULL,
    choices = c("Central Origin Resource System", "Cross-Origin Resource Sharing", "Client-Oriented REST Service", "Cached Object Response Standard"),
    correct = 2,
    explanation = "CORS permet a un navigateur d'acceder a des ressources d'un autre domaine. Le serveur autorise via le header Access-Control-Allow-Origin.",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_16", question = "Quel code HTTP signifie 'No Content' (succes sans corps de reponse) ?",
    code = NULL,
    choices = c("200", "201", "204", "304"),
    correct = 3,
    explanation = "204 No Content indique un succes mais sans corps de reponse. Souvent utilise pour DELETE.",
    difficulty = "facile", theme = "API REST"
  ),
  list(
    id = "api_17", question = "Qu'est-ce que HATEOAS ?",
    code = NULL,
    choices = c("Un protocole de securite", "Un principe REST ou la reponse contient des liens vers les actions possibles", "Un framework API", "Un format de serialisation"),
    correct = 2,
    explanation = "HATEOAS (Hypermedia As The Engine Of Application State): la reponse inclut des liens vers les ressources/actions associees.",
    difficulty = "difficile", theme = "API REST"
  ),
  list(
    id = "api_18", question = "Quelle est la difference entre authentification et autorisation ?",
    code = NULL,
    choices = c("Aucune difference", "Authentification = qui etes-vous, Autorisation = qu'avez-vous le droit de faire", "Authentification est cote client, Autorisation cote serveur", "Autorisation vient avant authentification"),
    correct = 2,
    explanation = "Authentification verifie l'identite (login). Autorisation verifie les permissions (droits d'acces).",
    difficulty = "moyen", theme = "API REST"
  ),
  list(
    id = "api_19", question = "Quel format est le plus couramment utilise pour les reponses d'API REST ?",
    code = NULL,
    choices = c("XML", "JSON", "CSV", "YAML"),
    correct = 2,
    explanation = "JSON (JavaScript Object Notation) est le standard de facto pour les APIs REST: leger, lisible, facile a parser.",
    difficulty = "facile", theme = "API REST"
  ),
  list(
    id = "api_20", question = "Que fait une requete OPTIONS (preflight) ?",
    code = NULL,
    choices = c("Cree une ressource", "Demande les methodes HTTP autorisees et verifie CORS", "Supprime le cache", "Redirige vers une autre URL"),
    correct = 2,
    explanation = "OPTIONS est une requete preflight envoyee par le navigateur pour verifier les methodes autorisees et la politique CORS du serveur.",
    difficulty = "difficile", theme = "API REST"
  )
)
