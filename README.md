# Sudoku DPLL - Solveur de Sudoku par SAT

![OCaml](https://img.shields.io/badge/OCaml-4.14-orange.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Status](https://img.shields.io/badge/status-completed-brightgreen.svg)

## Description

Solveur de Sudoku 9x9 utilisant l'algorithme DPLL (Davis-Putnam-Logemann-Loveland). Le projet transforme une grille de Sudoku en un probleme SAT (Satisfiability) et utilise l'algorithme DPLL pour trouver une solution.

L'idee est de representer chaque case de la grille comme un ensemble de variables booleennes, d'encoder les regles du Sudoku sous forme de clauses, puis de confier la recherche de solution a DPLL.

## Fonctionnalites

- Resolution de grilles de Sudoku 9x9
- Encodage des contraintes du Sudoku en clauses SAT
- Algorithme DPLL avec propagation unitaire
- Chargement de grilles depuis des fichiers texte
- Affichage de la grille resolue

## Architecture du projet

Le projet est decoupe en plusieurs modules.

Case.ml definit la structure d'une case de Sudoku avec sa ligne, sa colonne et sa valeur. Il contient les fonctions de creation et d'acces aux proprietes d'une case.

Adapteurs.ml assure la conversion entre la representation Sudoku et la representation SAT. Il transforme les contraintes du Sudoku (chaque ligne doit contenir des chiffres distincts, chaque colonne doit contenir des chiffres distincts, chaque bloc 3x3 doit contenir des chiffres distincts, chaque case doit avoir une et une seule valeur) en clauses logiques utilisables par DPLL.

Sudoku.ml est le module principal. Il gere le chargement des grilles depuis les fichiers .sudok, la conversion en probleme SAT, l'appel a DPLL pour la resolution, et la reconstruction de la grille solution a partir du modele trouve.

Les fichiers .sudok contiennent les grilles a resoudre. simple.sudok est une grille facile, ko.sudok est une grille plus difficile, et vide.sudok est une grille entierement vide.

## Installation et compilation
  git clone https://github.com/Diengelh/Sudoku-DPLL.git
  cd Sudoku-DPLL
  dune build
## Utilisation
  dune exec ./sudoku.exe simple.sudok
  dune exec ./sudoku.exe ko.sudok
  dune exec ./sudoku.exe vide.sudok

## Fonctionnement

### 1. Encodage du Sudoku en SAT

Chaque case (ligne i, colonne j) est representee par 9 variables booleennes :
- X(i,j,1) signifie que la case contient la valeur 1
- X(i,j,2) signifie que la case contient la valeur 2
- ...
- X(i,j,9) signifie que la case contient la valeur 9

Les contraintes du Sudoku sont encodees en clauses :

**Contrainte 1 : Chaque case contient au moins une valeur**
Pour chaque case (i,j) : (X(i,j,1) ∨ X(i,j,2) ∨ ... ∨ X(i,j,9))

**Contrainte 2 : Chaque case contient au plus une valeur**
Pour chaque case (i,j) et chaque paire de valeurs (v1, v2) avec v1 ≠ v2 : (¬X(i,j,v1) ∨ ¬X(i,j,v2))

**Contrainte 3 : Chaque ligne contient des valeurs distinctes**
Pour chaque ligne i, chaque valeur v, et chaque paire de colonnes (j1, j2) : (¬X(i,j1,v) ∨ ¬X(i,j2,v))

**Contrainte 4 : Chaque colonne contient des valeurs distinctes**
Pour chaque colonne j, chaque valeur v, et chaque paire de lignes (i1, i2) : (¬X(i1,j,v) ∨ ¬X(i2,j,v))

**Contrainte 5 : Chaque bloc 3x3 contient des valeurs distinctes**
Pour chaque bloc, chaque valeur v, et chaque paire de cases dans le bloc : (¬X(case1,v) ∨ ¬X(case2,v))

**Contrainte 6 : Cases deja remplies**
Pour chaque case deja remplie avec la valeur v : X(i,j,v)

### 2. Resolution avec DPLL

L'algorithme DPLL procede recursivement :

1. Propagation unitaire : Si une clause ne contient qu'un seul litteral, on l'affecte a vrai
2. Choix d'un litteral non affecte
3. Branchement : On essaie d'abord le litteral a vrai, puis a faux
4. Backtracking si une branche echoue

La propagation unitaire est essentielle pour le Sudoku car elle permet de deduire rapidement les valeurs forcees.

### 3. Decodage de la solution

Une fois que DPLL a trouve un modele (une affectation de toutes les variables), on reconstruit la grille en lisant pour chaque case la valeur v telle que X(i,j,v) est vrai.
## Modules et fonctions

### Case.ml

| Fonction | Description |
|----------|-------------|
| `make (ligne, colonne, valeur)` | Cree une case |
| `get_ligne case` | Retourne la ligne |
| `get_colonne case` | Retourne la colonne |
| `get_valeur case` | Retourne la valeur |

### Adapteurs.ml

| Fonction | Description |
|----------|-------------|
| `sudoku_to_sat grille` | Convertit une grille en formule SAT (liste de clauses) |
| `sat_to_sudoku modele` | Convertit un modele SAT en grille |

### Sudoku.ml

| Fonction | Description |
|----------|-------------|
| `charger fichier` | Charge une grille depuis un fichier |
| `afficher grille` | Affiche la grille |
| `resoudre fichier` | Charge, resout et affiche une grille |

## Auteur

- Elhadji Loum Dieng

## Licence

MIT
