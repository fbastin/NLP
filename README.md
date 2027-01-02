# NLP

Introductory class in Nonlinear Optimization (in French) — IFT 3515, Programmation non linéaire.

## Structure du dépôt

```
NLP/
├── README.md
├── LICENSE
├── Makefile      # Compilation de toutes les présentations
├── .gitignore
├── slides/       # Sources Beamer (.tex)
├── pdf/          # Présentations compilées
├── sty/          # Macros LaTeX communes
│   └── macros.tex
├── imgs/         # Figures (PDF, PNG, JPG)
└── code/         # Notebooks et scripts Julia, avec leurs figures
    └── Project.toml  # Environnement Julia des notebooks
```

## Plan du cours

| # | Sujet | Source | PDF |
| :--- | :--- | :--- | :--- |
| **01** | Programmation non linéaire : généralités | [`slides/01_General.tex`](slides/01_General.tex) | [`pdf/01_General.pdf`](pdf/01_General.pdf) |
| **02** | Fonctions à une variable | [`slides/02_Unidimensionel.tex`](slides/02_Unidimensionel.tex) | [`pdf/02_Unidimensionel.pdf`](pdf/02_Unidimensionel.pdf) |
| **03** | Fonctions à une variable : méthode de Newton | [`slides/03_Unidimenstionel-Newton.tex`](slides/03_Unidimenstionel-Newton.tex) | [`pdf/03_Unidimenstionel-Newton.pdf`](pdf/03_Unidimenstionel-Newton.pdf) |
| **04** | Optimisation sans contraintes | [`slides/04_Noncontraint.tex`](slides/04_Noncontraint.tex) | [`pdf/04_Noncontraint.pdf`](pdf/04_Noncontraint.pdf) |
| **05** | Optimisation sans contraintes : méthode de Newton | [`slides/05_Noncontraint-Newton.tex`](slides/05_Noncontraint-Newton.tex) | [`pdf/05_Noncontraint-Newton.pdf`](pdf/05_Noncontraint-Newton.pdf) |
| **06** | Optimisation sans contraintes : méthodes de région de confiance | [`slides/06_Noncontraint-RegionsConfiance.tex`](slides/06_Noncontraint-RegionsConfiance.tex) | [`pdf/06_Noncontraint-RegionsConfiance.pdf`](pdf/06_Noncontraint-RegionsConfiance.pdf) |
| **07** | Optimisation sans contraintes : gradient conjugué | [`slides/07_Noncontraint-GradientConjugue.tex`](slides/07_Noncontraint-GradientConjugue.tex) | [`pdf/07_Noncontraint-GradientConjugue.pdf`](pdf/07_Noncontraint-GradientConjugue.pdf) |
| **08** | Optimisation sans contraintes : méthode de Steihaug-Toint | [`slides/08_Noncontraint-SteihaugToint.tex`](slides/08_Noncontraint-SteihaugToint.tex) | [`pdf/08_Noncontraint-SteihaugToint.pdf`](pdf/08_Noncontraint-SteihaugToint.pdf) |
| **09** | Optimisation sous contraintes : méthodes de projection | [`slides/09_Contraint-Projection.tex`](slides/09_Contraint-Projection.tex) | [`pdf/09_Contraint-Projection.pdf`](pdf/09_Contraint-Projection.pdf) |
| **10** | Optimisation avec contraintes : conditions d'optimalité | [`slides/10_Contraint-KKT.tex`](slides/10_Contraint-KKT.tex) | [`pdf/10_Contraint-KKT.pdf`](pdf/10_Contraint-KKT.pdf) |
| **11** | Optimisation avec contraintes : conditions d'optimalité du deuxième ordre | [`slides/11_Contraint-DeuxiemeOrdre.tex`](slides/11_Contraint-DeuxiemeOrdre.tex) | [`pdf/11_Contraint-DeuxiemeOrdre.pdf`](pdf/11_Contraint-DeuxiemeOrdre.pdf) |
| **12** | Optimisation avec contraintes : méthodes de pénalité | [`slides/12_Contraint-Penalisation.tex`](slides/12_Contraint-Penalisation.tex) | [`pdf/12_Contraint-Penalisation.pdf`](pdf/12_Contraint-Penalisation.pdf) |
| **13** | Optimisation avec contraintes : méthodes de points intérieurs | [`slides/13_Contraint-MPI.tex`](slides/13_Contraint-MPI.tex) | [`pdf/13_Contraint-MPI.pdf`](pdf/13_Contraint-MPI.pdf) |
| **14** | Optimisation avec contraintes : méthode du Lagrangien augmenté (IFT 6515) | [`slides/14_Contraint-LagrangienAugmente.tex`](slides/14_Contraint-LagrangienAugmente.tex) | [`pdf/14_Contraint-LagrangienAugmente.pdf`](pdf/14_Contraint-LagrangienAugmente.pdf) |
| **15** | Optimisation sans contraintes : taux de convergence (aperçu commun, compléments pour IFT 6515) | [`slides/15_Noncontraint-TauxConvergence.tex`](slides/15_Noncontraint-TauxConvergence.tex) | [`pdf/15_Noncontraint-TauxConvergence.pdf`](pdf/15_Noncontraint-TauxConvergence.pdf) |
| **16** | Optimisation sans contraintes : méthodes sans dérivées et pas aléatoires (aperçu commun, compléments pour IFT 6515) | [`slides/16_Noncontraint-SansDerivees.tex`](slides/16_Noncontraint-SansDerivees.tex) | [`pdf/16_Noncontraint-SansDerivees.pdf`](pdf/16_Noncontraint-SansDerivees.pdf) |

## Utilisation de l'IA générative

L'utilisation d'outils d'IA générative est permise dans le volet numérique des devoirs et dans les
autres travaux du cours, à la **condition expresse** de la déclarer. Elle est **interdite** dans le
volet théorique des devoirs et aux examens. La déclaration est jointe au travail remis et indique :

- que l'IA générative a été utilisée ;
- les outils utilisés, avec le modèle s'il est connu ;
- les tâches complétées avec l'IA.

Par exemple : « Nous avons utilisé l'IA générative. Outil : opencode, avec le modèle gpt-oss-20b.
Tâches : première version du code de la recherche linéaire, révision du français du rapport. »
Les Bibliothèques de l'UdeM proposent aussi un
[formulaire de déclaration](https://boite-outils.bib.umontreal.ca/c.php?g=743753&p=5377614).

Une utilisation interdite ou non déclarée constitue un plagiat ou une fraude au sens de l'article 1.2 o) du règlement disciplinaire
([premier cycle](https://secretariatgeneral.umontreal.ca/public/secretariatgeneral/documents/doc_officiels/reglements/enseignement/ens30_3-reglement-disciplinaire-plagiat-fraude-etudiants-premier-cycle.pdf),
[cycles supérieurs](https://secretariatgeneral.umontreal.ca/public/secretariatgeneral/documents/doc_officiels/reglements/enseignement/ens30_12-reglement-disciplinaire-plagiat-fraude-etudiants-cycles-superieurs.pdf)).
Avec ou sans IA, vous demeurez responsables de
l'exactitude de ce que vous remettez.

## Notebooks Julia

Le dossier `code/` reprend les notebooks du dossier `NLP/` du dépôt
[optim](https://github.com/fbastin/optim), ainsi que l'introduction à Julia et
le notebook sur la fonction `dual`, copiés du même dépôt. L'introduction à Julia y est
tenue à jour sous le nom `introJulia.ipynb` : les deux fichiers doivent rester identiques.

Le préfixe `demo01_` à `demo10_` donne le numéro de la séance de démonstration où le
notebook est utilisé. Il ne correspond pas au numéro des présentations, indiqué dans la
dernière colonne. Un notebook sans préfixe n'est rattaché à aucune séance.

| Démo | Fichier | Sujet | Présentations |
| :--- | :--- | :--- | :--- |
| 1 | `demo01_introJulia.ipynb` | Introduction à Julia : installation, paquets, bloc-notes, bases du langage | – |
| 1 | `demo01_points critiques.ipynb`, `hermite_explanation.md` | Points critiques ; construction de la fonction de `fonction_hermite.pdf` | 01 |
| 2 | `demo02_univariate.ipynb` | Optimisation de fonctions univariées | 02 |
| 3 | `demo03_newton.ipynb` | Méthode de Newton | 03, 05 |
| 3 | `demo03_nonlinearsystems.ipynb` | Systèmes non linéaires | 03, 05 |
| 4 | `demo04_steepestdescent.ipynb` | Méthode de plus forte pente | 04 |
| 4 | `demo04_linesearch.ipynb` | Méthodes de recherche linéaire | 04 |
| 4 | `demo04_opencode/` | Juger du code écrit par une IA : recherche linéaire de Wolfe avec opencode | 04 |
| 5 | `demo05_Rosenbrock.ipynb`, `rosenbrock.jl` | Fonction de Rosenbrock, généralisée et en deux dimensions | 04 à 08 |
| 5 | `demo05_BenchmarkProfile.ipynb` | Profils de performance | 04 à 08 |
| 6 | `demo06_BasicTrustRegion.ipynb`, `btr.jl` | Algorithme de base de région de confiance | 06 |
| 6 | `demo06_produit_scalaire_illustration.ipynb` | Produit scalaire induit par une matrice symétrique définie positive | 07 |
| 7 | `demo07_Conjugate Gradient.ipynb` | Algorithme du gradient conjugué | 07 |
| 8 | `demo08_BasicTrustRegion-tcg.ipynb` | Méthode de Steihaug-Toint | 08 |
| 8 | `demo08_SecondOrderOptimisers.ipynb` | Région de confiance avec la bibliothèque SecondOrderOptimisers.jl : Steihaug-Toint sans matrice, préconditionnement, BFGS | 06 à 08 |
| 8 | `demo08_projectedgradient.ipynb` | Méthodes de projection | 09 |
| 9 | `demo09_kkt.ipynb` | Conditions de Karush-Kuhn-Tucker | 10 |
| 9 | `demo09_kkt_secondorder.ipynb` | Conditions KKT du deuxième ordre | 11 |
| 9 | `demo09_sur la fonction dual.ipynb` | Signe des multiplicateurs dans JuMP : fonctions `dual` et `shadow_price` | 10 |
| 10 | `demo10_penalty.ipynb` | Méthodes de pénalité | 12 |
| 10 | `demo10_ip.ipynb` | Méthodes de points intérieurs | 13 |
| – | `recuit.ipynb` | Recherche aléatoire et recuit simulé | 04, 16 |

Les images PNG et GIF de `code/`, et celles de `code/img/`, sont produites ou affichées
par ces notebooks.

### Environnement Julia

Les notebooks et scripts de `code/` partagent un environnement, `code/Project.toml`,
qui liste leurs paquets : ForwardDiff, Optim, Roots, JuMP avec Ipopt et HiGHS,
Plots, BenchmarkTools, entre autres. Pour les installer :

```bash
cd code
julia --project=. -e 'import Pkg; Pkg.instantiate()'
```

La bibliothèque de région de confiance SecondOrderOptimisers.jl, de J.-L. Chartrand,
n'est pas enregistrée dans le registre général de Julia : la section `[sources]` de
`code/Project.toml` l'installe depuis son
[dépôt GitHub](https://github.com/JLChartrand/SecondOrderOptimisers.jl), en suivant
sa branche `main`. `Pkg.update()` la met à jour.

Un noyau Jupyter installé par IJulia lance Julia avec `--project=@.` : les notebooks
de `code/` trouvent donc cet environnement d'eux-mêmes.

## Compilation

### Prérequis

Une distribution TeX Live complète, et Gnuplot : les présentations 01 et 02 y font
appel par le paquet `gnuplottex`, et sont donc compilées avec `-shell-escape`.

```bash
sudo apt-get install texlive-full gnuplot
```

Les noms de fichier ne peuvent contenir d'espace ou de point, excepté celui
précédant l'extension `tex` : `gnuplottex` ne les accepte pas.

### Avec `make`

Depuis la racine du dépôt :

```bash
make all                       # toutes les présentations
make pdf/10_Contraint-KKT.pdf  # une seule présentation
make clean                     # supprime les fichiers intermédiaires de LaTeX
```

Les PDF sont déposés dans `pdf/`, les fichiers intermédiaires restent dans `slides/`,
où ils sont ignorés par Git.

### Depuis un éditeur

Compiler le fichier depuis le dossier `slides/` : les macros sont lues par
`\input{../sty/macros}` et les figures cherchées dans `../imgs/` par `\graphicspath`.
Le PDF est alors produit dans `slides/`, où Git l'ignore ; la version à publier
est celle de `pdf/`, que `make` met à jour.
