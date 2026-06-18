# CLAUDE.md — CV académique LaTeX (Mathieu Rivière)

Fichier chargé automatiquement par Claude Code à l'ouverture d'une session sur
ce repo. **Source unique de contexte du projet.**

Objectif : produire et maintenir un **CV académique en LaTeX** (XeLaTeX),
compilé en PDF, à partir du CV markdown existant.

---

## 1. Profil utilisateur

- **Mathieu Rivière**, étudiant en **M1 « Humanités numériques et
  computationnelles »** à l'**École nationale des chartes** (ENC), ENS &
  Université PSL (depuis sept. 2025).
- Histoire des sciences + méthodes computationnelles. Mémoire en cours sur la
  **pasteurisation de la France (1870-1914)**.
- **Perspectives** : agrégation d'histoire puis doctorat à forte composante
  humanités numériques. Cherche un **stage de recherche en HN**.
- Emails : `mathieu.riviere@chartes.psl.eu` (acad.) / `mathieu.riviere.perso@gmail.com`.

## 2. Communication (préférences)

- **Tutoyer Mathieu.** Direct, pas condescendant, un peu vulgaire si ça se
  présente.
- **Fragmenter** : pas de pavés, listes/paragraphes courts, réponses ciblées.
- Quand il bloque, l'aider à trouver la réponse plutôt que la donner toute faite.
- Répondre en **français**.

## 3. Ressources et liens (fournis par Mathieu)

- **CV source (markdown)** :
  `/Users/mathieu/Documents/all_vaults_obsidian/main_vault/cv_mathieu_riviere_2026.md`
  → c'est la **source de vérité** du contenu. Le CV LaTeX en est la mise en forme.
- **Site perso** : <https://icimathieu.github.io/> (carnet, projets, CV, publications).
- **GitHub** : <https://github.com/icimathieu>
  - `vaucluse` — pipeline OCR/cartographie cartes postales (Hackathon ENC 2026).
  - `stylometrie_bardella_v1` — stylométrie oral/écrit.
  - `scraping_pdf` & `transcription` — dépôts du mémoire (scraping Gallica, OCR).
  - `latex_memoire` — le mini-mémoire (PDF :
    <https://github.com/icimathieu/latex_memoire/blob/main/memoire/main.pdf>).
- **Hugging Face** : <https://huggingface.co/icimathieu>
  - **Space portfolio cartes postales** :
    <https://huggingface.co/spaces/icimathieu/cartes_portfolio>
- **Projet LaTeX de référence** (mémoire, pour la config de compilation) :
  `/Users/mathieu/Documents/memoire/latex_memoire/`

## 4. Arborescence de ce repo

```
CV/
├── CLAUDE.md          # ce fichier
├── cv.tex             # LE CV (XeLaTeX, EB Garamond — sobre/formel) — cible compile
├── cv.pdf             # le livrable
├── .gitignore         # auxiliaires LaTeX ignorés (recréés à chaque compile)
└── cv_mathieu_riviere_2026_from_markdown.pdf   # ancien export pandoc (à supprimer ?)
```

### Décision de style (01/06/2026)

4 variantes de style ont été explorées (« Alégoria » serif Alegreya,
« Manifeste » grotesque Fira Sans, « Latérale » bandeau IBM Plex 2 colonnes,
« Grille » Inter minimal) **puis supprimées** : Mathieu veut **du sobre et du
formel** et garde `cv.tex` (EB Garamond, une colonne). Ne pas reproposer de
maquettes « designées » sans qu'il le demande.

## 5. Conventions techniques

### Environnement

- **macOS** + **TeX Live 2026**. Binaires : `/Library/TeX/texbin/`.
- Moteur : **XeLaTeX** (à cause de `fontspec` + polices OpenType). Pas de
  bibliographie biblatex pour le CV (publications/communications saisies à la
  main) → **pas besoin de biber** pour l'instant.

### Compilation

```bash
cd /Users/mathieu/Documents/CV
export PATH="/Library/TeX/texbin:$PATH"      # si binaires introuvables
latexmk -xelatex -interaction=nonstopmode cv.tex
# ou, au choix :
xelatex -interaction=nonstopmode cv.tex      # 1 passe suffit (pas de biblio/refs croisées)
```

### Polices (point important)

- Sur ce Mac, **fontconfig n'expose pas** les polices du texmf → `\setmainfont{EB
  Garamond}` **par nom échoue**. Il faut les charger **par fichier `.otf`**.
- Polices vérifiées (compile OK) : **EB Garamond**, **Libertinus** (package
  `libertinus`, serif + sans), **Junicode**.
- Choix retenu pour le CV : **EB Garamond** (corps + petites capitales pour les
  titres de section). Cf. préambule de `cv.tex`.
- Chargement type :
  ```latex
  \setmainfont{EBGaramond-Regular.otf}[
    ItalicFont=EBGaramond-Italic.otf,
    BoldFont=EBGaramond-Bold.otf,
    BoldItalicFont=EBGaramond-BoldItalic.otf]
  ```

### Mise en forme du CV

- CV en **un seul fichier** `cv.tex` (pas de découpage : c'est court).
- Macros maison : `\cvsection{}` (titre + filet), `\entry{date}{contenu}`
  (dates à gauche, contenu à droite via deux `minipage`).
- Langue : `polyglossia` français (cohérent avec le mémoire).
- Registre **académique sobre** : une colonne, serif, filets fins, pas d'icônes
  ni de photo (modifiable si Mathieu le souhaite).

### Structure du CV (ordre académique)

En-tête → Profil/Recherche → Formation → Expérience de recherche → Projets HN →
Compétences techniques → Langues → Diffusion & vulgarisation → Autres expériences.

### Écarts CV LaTeX vs markdown source (à reporter dans le .md un jour)

Le `cv.tex` contient du contenu **pas encore** dans le markdown source :

- **Stage DECIDON** (ajouté 31/05/2026). Projet **ANR DECIDON** (2026-2029),
  coord. Marie Puren (EPITA, qui codirige aussi le mémoire). Partenaires :
  EPITA, BnF, ENC, EHESS, Inria, LARHRA. Objet : IA générative + TAL pour la
  vie parlementaire sous la III\textsuperscript{e} République (1870-1940),
  circulation des problèmes publics presse↔Parlement, mise à l'agenda.
  Rôle de Mathieu : **partie NER** — guide & schéma d'annotation, coordination
  des annotations, sélection/entraînement/inférence de modèles NER, puis
  détection d'évènements. **Équivalent 5 mois temps plein.**
- `pero-ocr` ajouté aux compétences OCR (vient du mémoire, à confirmer).
- « Français langue maternelle » (évident, hors markdown).
- **Stylométrie Bardella retirée** du CV (01/06/2026), remplacée par le projet
  **FromLego2Hero** : projet de groupe (cours de Python), reconstitution de
  mosaïques fragmentées (tesselles) par VLM et/ou GNN, génération de données
  synthétiques (mosaïques Lego) + dégradation de données pour le transfert
  d'apprentissage ; soumis à une conférence d'humanités numériques. Daté 2026
  (à confirmer), sans lien de dépôt (non fourni).
- **Ajouts du 01/06/2026** : mémoire codirigé par **Anne Rasmussen** (EHESS) &
  **Marie Puren** (EPITA, ENC) — nommés dans l'entrée projet « Mémoire ».
  Mathieu est **membre de la Junior-Entreprise CartaData** (cité en Formation +
  projet Vaucluse). Compétences ajoutées : SQL ; graphes de connaissances & GNN ;
  génération de données synthétiques (augmentation/dégradation) ; IIIF & APIs
  patrimoniales (Gallica/BnF) ; conception de schémas & guides d'annotation ;
  pilotage de machines distantes/serveurs (SSH). Titres de publications en
  italique (*L'Ouvreuse*, *Le Monde diplomatique*).
- **Gotcha typo** : la césure française coupe les acronymes (« EPI-TA ») →
  emballer dans `\mbox{...}` (fait pour EPITA).

## 6. À faire / pistes

- [x] Style validé : EB Garamond sobre, une colonne, 2 pages.
- [ ] **Suggéré, en attente de Mathieu** : section « Communications / Publications »
  (sortir la soumission FromLego2Hero + le mini-mémoire) ; LinkedIn/ORCID dans
  l'en-tête ; ligne « carnet de recherche » (blog du site) ; résultat éventuel
  du hackathon ENC.
- [ ] Éventuelle version anglaise.
