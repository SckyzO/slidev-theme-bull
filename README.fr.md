# slidev-bull

Thème Slidev pour les présentations corporate Bull / Eviden.  
Entièrement conteneurisé — **Docker est le seul prérequis**.

---

## Prérequis

- [Docker](https://docs.docker.com/get-docker/) & Docker Compose

Aucun Node.js requis sur votre machine.

---

## Démarrage rapide

```bash
make
```

Ouvrez [http://localhost:3031](http://localhost:3031) dans votre navigateur.

Appuyez sur `F` pour le plein écran, `O` pour l'aperçu, `D` pour basculer dark/light.

---

## Layouts disponibles

| Layout | Usage |
|--------|-------|
| `cover` | Slide de titre / ouverture |
| `default` | Slide de contenu standard |
| `center` | Contenu centré — message fort, statistique |
| `section` | Séparateur de section (rouge) |
| `section-blue` | Séparateur de section (navy) |
| `section-grey` | Séparateur de section (gris / ardoise) |
| `two-cols` | Deux colonnes — ajouter `title:` dans le frontmatter |
| `two-cols-header` | En-tête commun + `::left::` / `::right::` |
| `three-cols` | Trois colonnes — `::center::` / `::right::` |
| `quote` | Grande citation sur fond rouge |
| `fact` | Grand chiffre / statistique clé |
| `statement` | Affirmation forte sur fond navy |
| `image-left` | Image gauche + contenu droite — ajouter `image:` |
| `image-right` | Contenu gauche + image droite — ajouter `image:` |
| `full` | Plein écran sans padding |
| `closing` | Slide de fin — ajouter `presenter:` et `date:` |

---

## Mode clair / sombre

Le thème supporte les deux modes. Appuyez sur **`D`** pendant la présentation pour basculer.

Pour forcer un mode dans `slides.md` :

```yaml
colorSchema: light   # ou dark / auto
```

---

## Pointeur laser

Appuyez sur **`L`** pour activer le pointeur laser (point rouge). **`L`** ou **`Échap`** pour désactiver.  
Également disponible dans la barre de navigation (icône ✦).

---

## Export

### PDF

```bash
make export
```

Génère `output/slides.pdf` via Chromium headless (Playwright).

### PPTX

La même commande `make export` génère aussi `output/slides.pptx` en convertissant le PDF via LibreOffice.

> **Note :** Le texte dans le PPTX est rendu en vecteurs (non éditable). Pour des slides éditables, utilisez l'import PDF intégré de PowerPoint.

### Fichier personnalisé

```bash
SLIDES_FILE=ma-presentation.md make export
```

---

## Commandes

```bash
make              # Démarre la présentation sur http://localhost:3030
make up-dark      # Force le mode sombre
make up-light     # Force le mode clair
make export       # Exporte PDF + PPTX dans ./output/
make build        # Build la SPA statique
make update       # Met à jour les dépendances npm (régénère package-lock.json)
make down         # Arrête les containers
make clean        # Arrête les containers + supprime le volume node_modules
make logs         # Affiche les logs du container
```

---

## Hors ligne

Les polices (Montserrat, Roboto) sont embarquées via les packages `@fontsource`.  
Aucun appel CDN — la présentation fonctionne entièrement hors ligne une fois l'image Docker construite.

---

## Raccourcis clavier

| Touche | Action |
|--------|--------|
| `→` / `Espace` | Slide suivant |
| `←` | Slide précédent |
| `Entrée` / `Page↓` | Suivant (télécommande) |
| `Retour` / `Page↑` | Précédent (télécommande) |
| `Début` | Premier slide |
| `Fin` | Dernier slide |
| `O` | Vue d'ensemble |
| `D` | Basculer dark / light |
| `F` | Plein écran |
| `L` | Pointeur laser |
| `C` | Mode dessin |
