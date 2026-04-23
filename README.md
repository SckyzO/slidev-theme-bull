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

Ouvrez [http://localhost:3030](http://localhost:3030) dans votre navigateur.

Appuyez sur `F` pour le plein écran, `O` pour l'aperçu, `D` pour basculer dark/light.

---

## Structure du projet

```
slidev-bull/
├── slides.md               ← votre présentation (entry point)
├── examples/
│   ├── layouts.md          ← référence complète de tous les layouts
│   ├── pro.md              ← exemple tech / observabilité
│   └── fun.md              ← exemple Star Wars / Matrix / LOTR
├── bull/                   ← thème (layouts, styles)
├── public/                 ← images et assets
├── setup/                  ← extensions Slidev (laser, raccourcis)
├── docker/                 ← Dockerfiles
└── scripts/                ← scripts de démarrage et d'export
```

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
| `two-cols` | Deux colonnes — `title:` optionnel |
| `two-cols-header` | En-tête commun + `::left::` / `::right::` |
| `three-cols` | Trois colonnes — `::center::` / `::right::` |
| `quote` | Grande citation sur fond rouge |
| `fact` | Grand chiffre / statistique clé |
| `statement` | Affirmation forte sur fond navy |
| `image-left` | Image gauche + contenu droite — `image:` requis |
| `image-right` | Contenu gauche + image droite — `image:` requis |
| `full` | Plein écran sans padding |
| `closing` | Slide de fin — `presenter:` et `date:` requis |

Voir `examples/layouts.md` pour des exemples copy-paste de chaque layout.

---

## Exemples

```bash
make layouts   # référence complète des layouts
make pro       # démo tech / observabilité
make fun       # démo Star Wars / Matrix / LOTR
```

---

## Mode clair / sombre

Appuyez sur **`D`** pendant la présentation pour basculer.

Pour forcer un mode au démarrage :

```bash
make up-dark
make up-light
```

Ou dans le frontmatter de `slides.md` :

```yaml
colorSchema: light   # ou dark / auto
```

---

## Pointeur laser

Appuyez sur **`L`** pour activer le pointeur laser. **`L`** ou **`Échap`** pour désactiver.  
Également disponible dans la barre de navigation (icône ✦).

---

## Export

```bash
make export
```

Génère `output/slides.pdf` et `output/slides.pptx`.

Fichier personnalisé :

```bash
SLIDES_FILE=examples/pro.md make export
```

> **Note :** Le texte dans le PPTX est rendu en vecteurs (non éditable). Pour des slides éditables, utilisez l'import PDF intégré de PowerPoint.

---

## Commandes

```bash
make              # Lance slides.md → http://localhost:3030
make up-dark      # Force le mode sombre
make up-light     # Force le mode clair
make fun          # Lance examples/fun.md
make pro          # Lance examples/pro.md
make layouts      # Lance examples/layouts.md
make export       # Exporte PDF + PPTX dans ./output/
make build        # Build la SPA statique
make update       # Met à jour les dépendances npm
make down         # Arrête les containers
make clean        # Arrête les containers + supprime les volumes node_modules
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

---

## Licence

AGPL-3.0 — [Thomas Bourcey](https://github.com/SckyzO) · thomas.bourcey@bull.com
