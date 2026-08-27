\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{rapportPFE}[2026/01/01 Rapport de stage PFE - CentraleGuard]
\LoadClass[a4paper,12pt]{report} % Classe du document

%--------------------- Packages ------------------------

\RequirePackage{titlesec} % Personnalisation des titres
\RequirePackage{tocloft}  % Personnalisation de la table des matières

\RequirePackage[french]{babel}
\RequirePackage[utf8]{inputenc}
\RequirePackage[section]{placeins}
\RequirePackage[T1]{fontenc}
\RequirePackage{mathtools}
\RequirePackage{siunitx}
\RequirePackage{float}
\RequirePackage{graphicx}
\RequirePackage{tabularx}
\RequirePackage{booktabs}
\RequirePackage{colortbl}
\RequirePackage[justification=centering]{caption}
\RequirePackage{subcaption}
\RequirePackage{nomencl}
\RequirePackage{fancyhdr}
\RequirePackage{url}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage[left=2.5cm,right=2.5cm,top=2cm,bottom=3.5cm]{geometry}
\RequirePackage{tikz}
\RequirePackage{xcolor}

% ---- Format des titres de chapitre / section ----
\titleformat{\chapter}[display]
  {\normalfont\huge\bfseries}{\chaptertitlename\ \thechapter}{20pt}{\Huge}
\titleformat{\section}
  {\normalfont\Large\bfseries}{\thesection}{1em}{}

% ---- Macro d'image "placeholder" -----------------------------
% Utilisée tant que les vraies captures/logos/diagrammes ne sont
% pas encore fournis. Remplacer \ph{...}{...}{Label} par
% \includegraphics[...]{chemin/reel.png} une fois le fichier disponible.
\newcommand{\ph}[3]{%
  \begin{tikzpicture}
    \node[draw, thick, dashed, minimum width=#1, minimum height=#2,
          align=center, text width=0.9*#1, font=\small\itshape,
          fill=gray!8] {#3};
  \end{tikzpicture}%
}

%-------------------- Informations sur le rapport ----------------------

\newcommand{\sujet}[1]{\renewcommand{\sujet}{#1}}
\newcommand{\titre}[1]{\renewcommand{\titre}{#1}}
\newcommand{\enseignant}[1]{\renewcommand{\enseignant}{#1}}
\newcommand{\encadrants}[1]{\renewcommand{\encadrants}{#1}}
\newcommand{\eleves}[1]{\renewcommand{\eleves}{#1}}
\newcommand{\etablissement}[1]{\renewcommand{\etablissement}{#1}}
\newcommand{\filiere}[1]{\renewcommand{\filiere}{#1}}
\newcommand{\organisme}[1]{\renewcommand{\organisme}{#1}}

\newcommand{\fairemarges}{
\makenomenclature
    \fancyhf{}
    \fancyheadoffset{1cm}
    \setlength{\headheight}{1.5cm}
    \fancyhead[R]{}
    \fancyhead[L]{\nouppercase{\leftmark}}
    \fancyfoot[C]{\thepage}
    \renewcommand{\footrulewidth}{0.4pt}
    \pagestyle{fancy}
}

\newcommand{\fairepagedegarde}{
\begin{titlepage}
    \centering
    \ph{3.5cm}{2cm}{Logo\\ \'Etablissement}\hfill
    \ph{4.5cm}{2cm}{Logo\\ Entreprise d'accueil}\par\vspace{0.5cm}
    {\scshape\LARGE \etablissement \par}
    \vspace{0.3cm}
    {\scshape\Large \textbf{Filière :} \filiere \par}
    \vspace{0.3cm}
    {\scshape\Large Rapport de Stage de Fin d'Études \par}
    \vspace{0.5cm}
    \rule{\linewidth}{0.2 mm} \\
    {\huge\bfseries \titre \par}
    \rule{\linewidth}{0.2 mm}
    \vspace{1.5cm}
    \vspace{0.5cm}

    \begin{minipage}[l]{0.42\textwidth}
    \raggedright
    {\large \textbf{Réalisé par :}\\[0.2cm] \eleves}
    \end{minipage}
    \hfill
    \begin{minipage}[r]{0.5\textwidth}
    \raggedleft
    {\large \textbf{Encadré par :}\\[0.2cm] \encadrants}
    \end{minipage}

    \vspace{1.2cm}
    \begin{center}
    {\large Organisme d'accueil : \organisme \par}
    \end{center}
    \vfill
    {\large Année Universitaire 2025-2026\par}
\end{titlepage}
}

\newcommand{\tabledematieres}{
\tableofcontents
\newpage
}
