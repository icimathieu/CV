# .latexmkrc — règles de compilation du CV
# But : garder la racine propre. Tous les auxiliaires (.aux .log .xdv .fls
# .fdb_latexmk .synctex.gz …) vont dans build/ ; seul cv.pdf revient à la racine.
#
# Compile simplement avec :  latexmk        (le moteur XeLaTeX est déjà fixé ici)

$pdf_mode = 5;              # 5 = XeLaTeX (xelatex -> .xdv -> xdvipdfmx -> .pdf)

$out_dir = 'build';        # sorties + auxiliaires confinés dans build/
$aux_dir = 'build';
system('mkdir -p build') unless -d 'build';

# Après une compilation réussie, recopier le PDF à la racine du projet.
$success_cmd = 'cp "build/%R.pdf" "%R.pdf"';
