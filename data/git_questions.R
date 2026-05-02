# Banque de Questions Git
git_questions <- list(
  list(
    id = "git_01", question = "Quelle commande initialise un nouveau depot Git ?",
    code = NULL,
    choices = c("git start", "git init", "git create", "git new"),
    correct = 2,
    explanation = "git init initialise un nouveau depot Git dans le repertoire courant en creant le dossier .git.",
    difficulty = "facile", theme = "Git"
  ),
  list(
    id = "git_02", question = "Quelle est la difference entre git merge et git rebase ?",
    code = NULL,
    choices = c("Merge reecrit l'historique, rebase non", "Merge cree un commit de fusion, rebase reecrit l'historique", "Aucune difference", "Rebase ne peut pas etre utilise avec des branches"),
    correct = 2,
    explanation = "git merge cree un nouveau commit de fusion. git rebase deplace les commits et reecrit l'historique lineairement.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_03", question = "Que fait la commande git stash ?",
    code = NULL,
    choices = c("Supprime les fichiers non suivis", "Sauvegarde temporairement les modifications non commitees", "Cree une nouvelle branche", "Annule le dernier commit"),
    correct = 2,
    explanation = "git stash met de cote les modifications en cours pour nettoyer le working directory. git stash pop les restaure.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_04", question = "Quelle commande affiche l'historique des commits ?",
    code = NULL,
    choices = c("git history", "git log", "git show", "git commits"),
    correct = 2,
    explanation = "git log affiche l'historique des commits. Options utiles: --oneline, --graph, --all.",
    difficulty = "facile", theme = "Git"
  ),
  list(
    id = "git_05", question = "Que fait git reset --hard HEAD~1 ?",
    code = NULL,
    choices = c("Supprime le dernier commit et garde les modifications", "Supprime le dernier commit ET les modifications", "Cree un nouveau commit qui annule le precedent", "Affiche le dernier commit"),
    correct = 2,
    explanation = "git reset --hard HEAD~1 supprime le dernier commit et toutes ses modifications. --soft garderait les modifs en staging.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_06", question = "Quelle est la difference entre git reset et git revert ?",
    code = NULL,
    choices = c("Aucune difference", "reset reecrit l'historique, revert cree un nouveau commit d'annulation", "revert est plus dangereux", "reset ne marche que sur la branche main"),
    correct = 2,
    explanation = "reset modifie l'historique (dangereux si partage). revert cree un nouveau commit qui annule, preservant l'historique.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_07", question = "Que contient le fichier .gitignore ?",
    code = NULL,
    choices = c("La liste des contributeurs", "Les patterns de fichiers a ignorer par Git", "La configuration du depot", "Les messages de commit"),
    correct = 2,
    explanation = ".gitignore liste les fichiers/dossiers que Git ne doit pas suivre (ex: node_modules/, *.log, .env).",
    difficulty = "facile", theme = "Git"
  ),
  list(
    id = "git_08", question = "Que fait git cherry-pick ?",
    code = "git cherry-pick abc1234",
    choices = c("Supprime un commit specifique", "Applique un commit specifique sur la branche courante", "Selectionne des fichiers a commiter", "Renomme un commit"),
    correct = 2,
    explanation = "cherry-pick copie un commit specifique d'une branche vers la branche courante.",
    difficulty = "difficile", theme = "Git"
  ),
  list(
    id = "git_09", question = "Quelle commande lie un depot local a un depot distant ?",
    code = NULL,
    choices = c("git connect origin url", "git remote add origin url", "git link origin url", "git push origin url"),
    correct = 2,
    explanation = "git remote add origin URL ajoute un depot distant nomme 'origin'.",
    difficulty = "facile", theme = "Git"
  ),
  list(
    id = "git_10", question = "Que fait git fetch par rapport a git pull ?",
    code = NULL,
    choices = c("Identique", "fetch telecharge sans fusionner, pull telecharge ET fusionne", "fetch est plus lent", "pull ne telecharge pas"),
    correct = 2,
    explanation = "git fetch telecharge les modifications distantes sans les appliquer. git pull = fetch + merge.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_11", question = "Dans quel etat se trouvent les fichiers apres git add ?",
    code = NULL,
    choices = c("Untracked", "Modified", "Staged (index)", "Committed"),
    correct = 3,
    explanation = "git add deplace les fichiers vers la zone de staging (index), prets pour le prochain commit.",
    difficulty = "facile", theme = "Git"
  ),
  list(
    id = "git_12", question = "Que fait git branch -d feature ?",
    code = NULL,
    choices = c("Cree la branche feature", "Supprime la branche feature (si fusionnee)", "Renomme la branche feature", "Affiche les details de la branche"),
    correct = 2,
    explanation = "-d supprime une branche deja fusionnee. -D force la suppression meme non fusionnee.",
    difficulty = "facile", theme = "Git"
  ),
  list(
    id = "git_13", question = "Que fait git bisect ?",
    code = NULL,
    choices = c("Divise un commit en deux", "Recherche dichotomique du commit qui a introduit un bug", "Fusionne deux branches", "Compare deux fichiers"),
    correct = 2,
    explanation = "git bisect fait une recherche binaire dans l'historique pour trouver le commit qui a introduit un bug.",
    difficulty = "difficile", theme = "Git"
  ),
  list(
    id = "git_14", question = "Que signifie HEAD en Git ?",
    code = NULL,
    choices = c("Le premier commit du depot", "Le pointeur vers le commit courant", "Le nom de la branche principale", "Le depot distant"),
    correct = 2,
    explanation = "HEAD est un pointeur qui reference le commit actuel. HEAD~1 = commit precedent, HEAD~2 = deux commits avant.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_15", question = "Que fait git rebase -i HEAD~3 ?",
    code = NULL,
    choices = c("Supprime 3 commits", "Ouvre un rebase interactif pour les 3 derniers commits", "Cree 3 nouvelles branches", "Affiche les 3 derniers commits"),
    correct = 2,
    explanation = "Le rebase interactif permet de reordonner, fusionner (squash), editer ou supprimer les commits selectionnes.",
    difficulty = "difficile", theme = "Git"
  ),
  list(
    id = "git_16", question = "Comment annuler un git add (desindexer) ?",
    code = NULL,
    choices = c("git undo add", "git restore --staged fichier", "git remove fichier", "git delete staged"),
    correct = 2,
    explanation = "git restore --staged fichier retire le fichier de la zone de staging. Anciennement: git reset HEAD fichier.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_17", question = "Quel workflow Git utilise les branches develop, feature, release et hotfix ?",
    code = NULL,
    choices = c("GitHub Flow", "GitFlow", "Trunk-based development", "Feature Branch Workflow"),
    correct = 2,
    explanation = "GitFlow definit des branches specifiques: main, develop, feature/*, release/*, hotfix/*.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_18", question = "Que fait git tag v1.0 ?",
    code = NULL,
    choices = c("Cree une branche v1.0", "Cree un tag (etiquette) sur le commit courant", "Renomme le depot", "Archive le projet"),
    correct = 2,
    explanation = "git tag cree une etiquette sur un commit, souvent utilise pour marquer les versions (releases).",
    difficulty = "facile", theme = "Git"
  ),
  list(
    id = "git_19", question = "Comment resoudre un conflit de merge ?",
    code = NULL,
    choices = c("git resolve", "Editer manuellement les fichiers, puis git add et git commit", "git merge --force", "git conflict --fix"),
    correct = 2,
    explanation = "Les conflits sont marques dans les fichiers (<<<<, ====, >>>>). Il faut les editer manuellement, puis add et commit.",
    difficulty = "moyen", theme = "Git"
  ),
  list(
    id = "git_20", question = "Que fait git clone --depth 1 ?",
    code = NULL,
    choices = c("Clone seulement le premier fichier", "Clone avec un historique limite au dernier commit (shallow clone)", "Clone dans un sous-dossier", "Clone sans le .git"),
    correct = 2,
    explanation = "--depth 1 cree un shallow clone avec seulement le dernier commit, plus rapide pour les gros depots.",
    difficulty = "difficile", theme = "Git"
  )
)
