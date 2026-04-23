---
theme: ../bull
title: Guide des layouts — Thème Bull
class: text-left
transition: slide-left | slide-right
wakeLock: true
mdc: true
colorSchema: auto
presenter: true
overviewSnapshots: true
contextMenu: false
lineNumbers: false
export:
  dark: false
  withClicks: false
themeConfig:
  primary: '#ff5539'
  secondary: '#002870'
htmlAttrs:
  lang: fr
---

# Guide des layouts
## Référence complète du thème Bull

Bull Delivery Team · 2026

<!--
Ce fichier est votre référence.
Chaque slide montre un layout avec le frontmatter exact à copier-coller.
Appuyez sur D pour basculer dark / light mode.
-->

---
layout: section
---

# Layouts de contenu
## default · two-cols · two-cols-header · three-cols

---
layout: default
---

# `layout: default` — Contenu standard

Le layout de base. Titre souligné en rouge, corps en Roboto.

- **Texte en gras** pour les points importants
- Texte courant avec du `code inline` bien lisible
- *Italique* pour les termes techniques ou citations courtes

> Utilisez le blockquote pour un point clé, une règle, ou une mise en garde.

Terminez vos listes par une ligne récapitulative quand c'est pertinent.

<!--
Quand l'utiliser : la majorité de vos slides.
À éviter : plus de 6 bullets — préférez deux slides ou un two-cols.
-->

---
layout: default
---

# `layout: default` — Tableau

Idéal pour les comparaisons, inventaires, ou matrices de décision.

| Colonne A | Colonne B | Colonne C | Statut |
|---|---|---|---|
| Valeur 1 | Description courte | `endpoint/v1` | ✅ Actif |
| Valeur 2 | Description courte | `endpoint/v2` | ⚠️ Beta |
| Valeur 3 | Description courte | `endpoint/v3` | ❌ Déprécié |

Les en-têtes sont automatiquement en **navy**, les lignes paires légèrement teintées.

<!--
Conseil : gardez 4 colonnes maximum pour la lisibilité.
Les emojis ✅⚠️❌ sont vos amis pour les statuts.
-->

---
layout: default
---

# `layout: default` — Bloc de code

Coloration syntaxique Shiki. Révélation progressive avec `{1|2|3}`.

```bash {1|2|3}
# Étape 1 : construction de l'image
docker build -t mon-app:latest .

# Étape 2 : lancement du container
docker run -d -p 8080:8080 --name mon-app mon-app:latest

# Étape 3 : vérification
curl -s http://localhost:8080/health | jq .status
```

Langages supportés : `bash`, `yaml`, `json`, `typescript`, `python`, `go`, `sql`, `text`…

<!--
Important : "promql" n'est pas supporté par Shiki → utilisez "text" pour les requêtes PromQL.
La révélation {1|2|3} fonctionne aussi sur les lignes : {2,4} pour les lignes 2 et 4.
-->

---
layout: two-cols
title: Comparaison côte à côte
---

**`layout: two-cols`**

Colonne gauche — slot par défaut.

- Point 1
- Point 2
- Point 3

Séparé de la droite par un trait rouge discret.

::right::

**Colonne droite**

Slot nommé `::right::`.

- Résultat A
- Résultat B
- Résultat C

<!--
Frontmatter :
  layout: two-cols
  title: Mon titre   ← optionnel, ajoute un H1 au-dessus des colonnes

Quand l'utiliser : comparaisons, avant/après, théorie/pratique.
Sans "title:", les colonnes occupent toute la hauteur.
-->

---
layout: two-cols-header
---

# `layout: two-cols-header`

Un titre commun au-dessus des deux colonnes. Idéal quand les deux côtés partagent un contexte.

::left::

**Colonne gauche**

Slot `::left::` — contenu de gauche.

- Item A
- Item B

::right::

**Colonne droite**

Slot `::right::` — contenu de droite.

- Item C
- Item D

<!--
Différence avec two-cols :
- two-cols       → title: dans le frontmatter (optionnel)
- two-cols-header → le slot DEFAULT est le header, puis ::left:: et ::right::

Quand l'utiliser : quand le titre doit introduire les DEUX colonnes simultanément.
-->

---
layout: three-cols
title: Vue en trois colonnes
---

## Colonne 1

Slot par défaut.

- Item A
- Item B
- Item C

::center::

## Colonne 2

Slot `::center::`.

- Item D
- Item E
- Item F

::right::

## Colonne 3

Slot `::right::`.

- Item G
- Item H
- Item I

<!--
Frontmatter :
  layout: three-cols
  title: Mon titre   ← optionnel

Slots : default (gauche) · ::center:: · ::right::
Quand l'utiliser : stack technique, 3 phases, 3 équipes, 3 options.
Éviter les longues listes — 5 items max par colonne pour la lisibilité.
-->

---
layout: section
---

# Layouts de séparation
## section · section-blue · section-grey

---
layout: section
---

# `layout: section`
## Séparateur rouge — marque le début d'une grande partie

<!--
Fond rouge (bg-section-red.jpg).
Usage : ouverture de chapitre principal.
Dark mode : même fond, texte blanc.

Frontmatter minimal :
  ---
  layout: section
  ---
  # Titre de la partie
  ## Sous-titre optionnel
-->

---
layout: section-blue
---

# `layout: section-blue`
## Séparateur navy — deuxième niveau de structure

<!--
Fond navy (bg-section-navy.jpg).
Usage : sous-partie, transition thématique.
Dark mode : même fond, texte blanc.
-->

---
layout: section-grey
---

# `layout: section-grey`
## Séparateur gris — troisième niveau ou pause visuelle

<!--
Fond gris clair en light mode (bg-content.jpg).
Fond ardoise foncé en dark mode (#1e293b) — DISTINCT du section-blue.
Usage : intermède, récapitulatif intermédiaire, transition douce.
-->

---
layout: section
---

# Layouts d'impact
## quote · fact · statement · center

---
layout: quote
---

Toute technologie suffisamment avancée est indiscernable de la magie.

<small>Arthur C. Clarke — Loi de Clarke, 1973</small>

<!--
Frontmatter :
  ---
  layout: quote
  ---
  Votre citation ici.
  <small>Auteur — Source, Année</small>

Fond rouge, grande citation blanche centrée.
Quand l'utiliser : clore une partie, marquer une transition, frapper les esprits.
-->

---
layout: fact
---

# 99,9 %

Disponibilité cible — soit moins de **8h46** d'indisponibilité par an

<!--
Frontmatter :
  ---
  layout: fact
  ---
  # Le chiffre
  Description ou contexte sous le chiffre

H1 = grand nombre rouge · paragraphe = description grise
Quand l'utiliser : KPI, SLA, statistique clé à mettre en avant.
-->

---
layout: statement
---

# Un service non monitoré est un service dont vous n'êtes pas responsable.

## — Règle d'or de l'ingénierie SRE

<!--
Frontmatter :
  ---
  layout: statement
  ---
  # L'affirmation forte
  ## Sous-titre ou attribution optionnel

Fond navy, texte blanc centré.
Quand l'utiliser : principe, règle, affirmation que vous voulez que la salle retienne.
-->

---
layout: center
---

# Message unique, impact maximal

Utilisez `layout: center` pour **un seul message** — chiffre clé, alerte, point de bascule.  
Pas de liste. Pas de tableau. Une seule idée.

<!--
Frontmatter :
  ---
  layout: center
  ---
  # Votre message

Fond blanc/sombre standard, contenu parfaitement centré.
Quand l'utiliser : chiffre choc, transition forte, pause pédagogique.
-->

---
layout: section
---

# Layouts image & plein écran
## image-left · image-right · full

---
layout: image-left
image: /bg-content.jpg
backgroundSize: cover
---

# `layout: image-left`

Image à gauche, contenu à droite.

```yaml
---
layout: image-left
image: /mon-image.png
backgroundSize: cover   # ou: contain
---
```

- `cover` : remplit le panneau (recadre si besoin)
- `contain` : affiche en entier sans rogner

<!--
Props disponibles :
  image: /chemin/vers/image.png   ← obligatoire
  backgroundSize: cover           ← optionnel, défaut: cover

Quand l'utiliser : screenshot d'interface, diagramme d'architecture, photo terrain.
-->

---
layout: image-right
image: /bg-section-navy.jpg
backgroundSize: cover
---

# `layout: image-right`

Contenu à gauche, image à droite.

```yaml
---
layout: image-right
image: /mon-schema.png
backgroundSize: contain
---
```

Même props que `image-left`, panneau inversé.

<!--
Astuce : alternez image-left et image-right sur des slides consécutives
pour rythmer visuellement la présentation.
-->

---
layout: full
---

<div style="width:100%;height:100%;display:flex;flex-direction:column;align-items:center;justify-content:center;background:var(--bull-bg);gap:1.5rem;padding:2rem;">
  <div style="font-family:Montserrat,sans-serif;font-weight:700;font-size:1.4rem;color:#ff5539">
    layout: full — plein écran sans padding
  </div>
  <div style="font-family:'Roboto',sans-serif;font-size:0.9rem;color:var(--bull-text-muted);text-align:center;max-width:600px;line-height:1.8">
    Ce layout ne fait rien — il expose juste le slot directement.<br/>
    À vous de remplir avec du HTML, un composant Vue, un iframe, ou un terminal.
  </div>
  <div style="font-family:monospace;font-size:0.8rem;background:var(--bull-code-bg);color:var(--bull-code-text);padding:0.8rem 1.5rem;border-radius:4px;border-left:3px solid #ff5539">
    layout: full → aucun padding, aucun titre, aucun footer automatique
  </div>
</div>

<!--
Frontmatter :
  ---
  layout: full
  ---
  Votre contenu HTML/Vue ici

Quand l'utiliser : dashboard plein écran, démo live, capture annotée,
terminal de déploiement, carte, ou n'importe quel contenu qui a besoin de tout l'espace.
-->

---
layout: section
---

# Layouts spéciaux
## closing · end

---
layout: closing
presenter: Prénom Nom
date: Équipe · 2026
---

# `layout: closing`

contact@exemple.fr

<!--
Frontmatter :
  ---
  layout: closing
  presenter: Prénom Nom    ← affiché en bas à gauche
  date: Mois Année         ← affiché en bas à droite
  ---
  # Titre (ex : "Questions ?")
  Sous-contenu (email, lien, mention)

Fond rouge avec image, logo Bull blanc.
Quand l'utiliser : slide de fin de présentation — toujours la dernière.
-->

---
layout: default
---

# Récapitulatif — Tous les layouts

| Layout | Usage principal | Props notables |
|---|---|---|
| `default` | Contenu standard | — |
| `center` | Message unique centré | — |
| `two-cols` | Comparaison gauche/droite | `title:` (optionnel) |
| `two-cols-header` | Header + 2 colonnes | slots `::left::` `::right::` |
| `three-cols` | 3 colonnes | `title:` · slots `::center::` `::right::` |
| `section` | Séparateur rouge | — |
| `section-blue` | Séparateur navy | — |
| `section-grey` | Séparateur gris / ardoise | — |
| `quote` | Citation sur fond rouge | `<small>` pour l'attribution |
| `fact` | Grand chiffre / stat | H1 = chiffre · `p` = description |
| `statement` | Affirmation forte sur navy | H1 = message · H2 = sous-titre |
| `image-left` | Image gauche + contenu | `image:` · `backgroundSize:` |
| `image-right` | Contenu + image droite | `image:` · `backgroundSize:` |
| `full` | Plein écran sans padding | — |
| `closing` | Slide de fin | `presenter:` · `date:` |
| `end` | Alternative minimaliste | — |

<!--
Raccourcis clavier utiles rappel :
D → dark/light  |  O → overview  |  F → fullscreen  |  L → laser pointer
-->
