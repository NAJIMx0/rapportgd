# Rapport CentraleGuard — LaTeX

Ce dossier contient un rapport de stage PFE complet, structuré comme le
modèle que tu as fourni (OptiFlow / ENSIAS), mais adapté à **ton propre
projet CentraleGuard** à partir du résumé de projet fourni. J'ai
compilé ce dossier moi-même avec `pdflatex` pour vérifier qu'il ne
contient aucune erreur — `main.pdf` est déjà généré et inclus.

## Comment compiler

N'importe quel outil qui exécute `pdflatex` / `latexmk` sur un dossier
LaTeX standard fonctionnera (Overleaf, TeX Live en local, VS Code +
LaTeX Workshop, etc.). Peu importe l'outil exact que ton ami t'a
recommandé ("prism.openai" ou autre) — tant qu'il compile des fichiers
`.tex` classiques, ce dossier fonctionnera tel quel.

En local (Linux/Mac avec TeX Live installé, ou via `apt install
texlive-full texlive-lang-french`) :

```bash
cd rapport
pdflatex main.tex
pdflatex main.tex   # une 2e fois pour la table des matières / références
```

Sur Overleaf : crée un nouveau projet vide, uploade tout le contenu de
ce dossier (en gardant la structure des sous-dossiers), et compile
`main.tex`.

**Important :** ce rapport utilise `\usepackage[french]{babel}`. Si tu
compiles en local et que ça plante avec une erreur `french.ldf not
found`, installe le paquet de langue française de TeX Live :
`sudo apt install texlive-lang-french` (Overleaf l'a déjà par défaut).

## Structure du dossier

```
main.tex                 <- fichier principal, à compiler
rapportPFE.cls            <- classe du document (mise en page, page de garde)
Chapters/
  dedication.tex
  acknowledgements.tex
  resume.tex               <- résumé en français
  abstract.tex              <- résumé en anglais
  acronyms.tex
  introduction.tex          <- introduction générale
  chap1.tex                 <- Contexte général
  chap2.tex                 <- Analyse et Conception (UML)
  chap3.tex                 <- Réalisation
  conclusion_generale.tex
  bibliographie.tex
```

## Ce qu'il te reste à compléter

Ce rapport compile sans erreur tel quel, mais plusieurs endroits sont
volontairement laissés en placeholder car je n'ai pas ces
informations :

1. **Page de garde** (`main.tex`, en haut) : nom de famille, noms des
   encadrants académique/entreprise, nom réel de l'organisme d'accueil.
2. **Section "Organisme d'accueil"** (`Chapters/chap1.tex`) : à
   compléter avec la vraie description de l'entreprise.
3. **Logos** : actuellement remplacés par des cadres en pointillés
   (macro `\ph{largeur}{hauteur}{texte}` définie dans
   `rapportPFE.cls`). Pour insérer un vrai logo, remplace par exemple :

   ```latex
   \ph{3.5cm}{2cm}{Logo Établissement}
   ```

   par :

   ```latex
   \includegraphics[width=3.5cm]{logo/emsi.png}
   ```

   (placer le fichier image dans le dossier `logo/`).
4. **Diagrammes UML et captures d'écran** (`Chapters/chap2.tex` et
   `chap3.tex`) : mêmes cadres en pointillés `\ph{...}{...}{...}` à
   remplacer par de vrais `\includegraphics{...}` une fois que tu as
   exporté tes diagrammes UML (PlantUML) et tes captures d'écran
   Grafana/Docker en images.
5. Le contenu technique (architecture, résilience, Kafka/IA, CI/CD,
   difficultés rencontrées) est déjà rédigé à partir du résumé détaillé
   de ton projet. Relis-le et ajuste les détails que je n'aurais pas
   ou mal repris.

Cherche `\`A compléter` dans les fichiers pour repérer rapidement tous
les endroits à remplir.
"# rapportgd" 
