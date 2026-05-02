# Banque de Questions Python
python_questions <- list(
  list(
    id = "py_01", question = "Quel sera l'affichage du code suivant ?",
    code = 'def func(a, b=[]):\n    b.append(a)\n    return b\n\nprint(func(1))\nprint(func(2))',
    choices = c("[1] puis [2]", "[1] puis [1, 2]", "[1, 2] puis [1, 2]", "Erreur : TypeError"),
    correct = 2,
    explanation = "Les arguments mutables par defaut sont partages entre les appels. Au 2e appel, b contient deja [1].",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_02", question = "Que retourne cette expression ?",
    code = '[x**2 for x in range(5) if x % 2 == 0]',
    choices = c("[0, 4, 16]", "[1, 9, 25]", "[0, 1, 4, 9, 16]", "[4, 16]"),
    correct = 1,
    explanation = "range(5) donne 0-4. Le filtre garde 0,2,4. Carres: 0,4,16.",
    difficulty = "facile", theme = "Python"
  ),
  list(
    id = "py_03", question = "Que retourne ce code ?",
    code = 'texte = "CodinGame"\nprint(texte[::-1])',
    choices = c('"CodinGame"', '"emaniGoC"', '"emaGnidoC"', "Erreur"),
    correct = 3,
    explanation = "[::-1] inverse la chaine. 'CodinGame' inverse = 'emaGnidoC'.",
    difficulty = "facile", theme = "Python"
  ),
  list(
    id = "py_04", question = "Quelle methode retourne une valeur par defaut si la cle n'existe pas ?",
    code = NULL,
    choices = c("dict.find(key, default)", "dict.get(key, default)", "dict.fetch(key, default)", "dict.default(key, value)"),
    correct = 2,
    explanation = ".get(key, default) retourne la valeur ou le defaut sans lever d'exception.",
    difficulty = "facile", theme = "Python"
  ),
  list(
    id = "py_05", question = "Que va afficher ce code ?",
    code = 'x = 10\ndef foo():\n    x = 20\n    def bar():\n        nonlocal x\n        x = 30\n    bar()\n    print(x)\nfoo()\nprint(x)',
    choices = c("30 puis 30", "20 puis 10", "30 puis 10", "20 puis 30"),
    correct = 3,
    explanation = "'nonlocal' modifie x dans foo() (pas global). foo() affiche 30, x global reste 10.",
    difficulty = "difficile", theme = "Python"
  ),
  list(
    id = "py_06", question = "Quel est le role d'un decorateur en Python ?",
    code = NULL,
    choices = c("Ajouter des commentaires automatiques", "Modifier le comportement d'une fonction sans changer son code", "Convertir une fonction en classe", "Optimiser les performances"),
    correct = 2,
    explanation = "Un decorateur prend une fonction et retourne une version modifiee sans toucher au code source.",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_07", question = "Que va afficher ce code ?",
    code = 't = (1, 2, [3, 4])\nt[2].append(5)\nprint(t)',
    choices = c("Erreur : tuples immuables", "(1, 2, [3, 4, 5])", "(1, 2, [3, 4])", "(1, 2, 3, 4, 5)"),
    correct = 2,
    explanation = "Le tuple est immuable mais la liste qu'il contient est mutable. On peut modifier la liste.",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_08", question = "Que retourne cette expression ?",
    code = 'f = lambda x, y: x if x > y else y\nprint(f(10, 20))',
    choices = c("10", "20", "(10, 20)", "Erreur de syntaxe"),
    correct = 2,
    explanation = "La lambda retourne le plus grand. 10 < 20, donc retourne 20.",
    difficulty = "facile", theme = "Python"
  ),
  list(
    id = "py_09", question = "Quelle est la difference principale entre un generateur et une liste ?",
    code = NULL,
    choices = c("Un generateur est plus rapide", "Un generateur produit les elements a la demande (lazy evaluation)", "Un generateur ne contient que des nombres", "Un generateur est immuable"),
    correct = 2,
    explanation = "Un generateur utilise yield et produit les valeurs une par une sans tout stocker en memoire.",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_10", question = "Que va afficher ce code ?",
    code = 'try:\n    result = 10 / 0\nexcept ZeroDivisionError:\n    print("Erreur")\nfinally:\n    print("Fin")',
    choices = c('"Erreur" seulement', '"Fin" seulement', '"Erreur" puis "Fin"', "Le programme crash"),
    correct = 3,
    explanation = "except attrape l'erreur, finally s'execute toujours. On voit 'Erreur' puis 'Fin'.",
    difficulty = "facile", theme = "Python"
  ),
  list(
    id = "py_11", question = "Que va afficher ce code (polymorphisme) ?",
    code = 'class Animal:\n    def parler(self): return "..."\nclass Chat(Animal):\n    def parler(self): return "Miaou"\nclass Chien(Animal):\n    def parler(self): return "Woof"\nfor a in [Chat(), Chien(), Animal()]:\n    print(a.parler())',
    choices = c('"..." trois fois', '"Miaou", "Woof", "..."', '"Miaou", "Woof", "Miaou"', "Erreur"),
    correct = 2,
    explanation = "Polymorphisme: chaque objet appelle sa propre version de parler().",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_12", question = "Que va afficher ce code ?",
    code = 'def func(*args, **kwargs):\n    print(len(args), len(kwargs))\nfunc(1, 2, 3, a=4, b=5)',
    choices = c("5 0", "3 2", "2 3", "Erreur"),
    correct = 2,
    explanation = "*args capture les positionnels (3), **kwargs les nommes (2).",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_13", question = "Que retourne a & b ?",
    code = 'a = {1, 2, 3, 4}\nb = {3, 4, 5, 6}\nprint(a & b)',
    choices = c("{1, 2, 3, 4, 5, 6}", "{3, 4}", "{1, 2, 5, 6}", "Erreur"),
    correct = 2,
    explanation = "& sur les sets = intersection. Elements communs: {3, 4}.",
    difficulty = "facile", theme = "Python"
  ),
  list(
    id = "py_14", question = "Quel est l'avantage du context manager (with) ?",
    code = 'with open("fichier.txt") as f:\n    contenu = f.read()',
    choices = c("Code plus rapide", "Ressources liberees automatiquement meme en cas d'erreur", "Lecture de plusieurs fichiers", "Compression automatique"),
    correct = 2,
    explanation = "Le context manager garantit la fermeture du fichier meme si une exception survient.",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_15", question = "Que va afficher ce code ?",
    code = 'for i, f in enumerate(["a","b","c"], start=1):\n    print(f"{i}: {f}")',
    choices = c('"0: a", "1: b", "2: c"', '"1: a", "2: b", "3: c"', '"a: 1", "b: 2", "c: 3"', "Erreur"),
    correct = 2,
    explanation = "enumerate avec start=1 commence le compteur a 1.",
    difficulty = "facile", theme = "Python"
  ),
  list(
    id = "py_16", question = "Que va afficher ce code ?",
    code = 'a = [1, 2, 3]\nb = [1, 2, 3]\nc = a\nprint(a == b, a is b, a is c)',
    choices = c("True True True", "True False True", "True False False", "False False True"),
    correct = 2,
    explanation = "== compare les valeurs, 'is' compare les identites memoire. a et b sont egaux mais pas le meme objet.",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_17", question = "Que retourne ce code ?",
    code = 'nums = [1, 2, 3, 4, 5]\nresult = list(map(lambda x: x*2, filter(lambda x: x > 2, nums)))\nprint(result)',
    choices = c("[2, 4, 6, 8, 10]", "[6, 8, 10]", "[3, 4, 5]", "[1, 2]"),
    correct = 2,
    explanation = "filter garde >2: [3,4,5]. map multiplie par 2: [6,8,10].",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_18", question = "Quel module fournit @dataclass en Python ?",
    code = NULL,
    choices = c("collections", "typing", "dataclasses", "attrs"),
    correct = 3,
    explanation = "@dataclass vient du module 'dataclasses' (Python 3.7+). Il genere __init__, __repr__, __eq__.",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_19", question = "Que retourne ce code ?",
    code = 'result = {k: v for k, v in zip("abc", [1,2,3])}\nprint(result)',
    choices = c("{'a':1, 'b':2, 'c':3}", "[('a',1), ('b',2), ('c',3)]", "{'abc': [1,2,3]}", "Erreur"),
    correct = 1,
    explanation = "zip cree des paires, la comprehension de dict les transforme en dictionnaire.",
    difficulty = "moyen", theme = "Python"
  ),
  list(
    id = "py_20", question = "Les type hints sont-elles verifiees a l'execution ?",
    code = 'def add(a: int, b: int) -> int:\n    return a + b\nprint(add("hello", " world"))',
    choices = c("Oui, TypeError", "Non, affiche 'hello world'", "Oui, en mode strict", "Non, mais crash quand meme"),
    correct = 2,
    explanation = "Les type hints sont indicatifs et NON verifiees a l'execution. Il faut mypy pour cela.",
    difficulty = "difficile", theme = "Python"
  )
)
