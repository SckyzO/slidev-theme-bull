---
theme: ./theme
title: Titre de la présentation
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

# Titre de la présentation
## Sous-titre ou description de la session

Prénom Nom · Équipe · Mois Année

<!-- Notes : slide d'ouverture. Présenter le contexte, les participants, la durée. -->

---
layout: section
---

# Partie 1
## Titre de la première section

<!-- Annoncer la première partie. Laisser 2-3 secondes. -->

---
layout: default
---

# Slide de contenu standard

Lorem ipsum dolor sit amet, **élément mis en valeur** et texte courant en Roboto.

- **Point A** : description concise de l'élément
- Point B : avec du `code inline` bien lisible
- Point C : troisième élément de la liste

> Un blockquote pour mettre en valeur un point clé ou une citation importante.

<!-- Insister sur le point B. -->

---
layout: default
---

# Tableau de données

| Composant | Rôle | Accès |
|---|---|---|
| Service A | Description fonctionnelle | `/api/v1/resource` |
| Service B | Description fonctionnelle | `/api/v2/other` |
| Service C | Description fonctionnelle | `/health` |
| Service D | Description fonctionnelle | `/metrics` |

<!-- Demander si les participants connaissent déjà la différence entre A et B avant d'expliquer. -->

---
layout: default
---

# Bloc de code

Exemple avec coloration syntaxique et révélation progressive :

```bash {1|2|3}
# Étape 1 : initialisation
./setup.sh --env production

# Étape 2 : vérification
curl -s http://localhost:8080/health | jq .
```

<!-- Démontrer en live si possible — les 3 étapes progressives. -->

---
layout: two-cols
title: Comparaison côte à côte
---

**Option A**

- Avantage 1
- Avantage 2
- Avantage 3
- Contrainte : rétention courte

::right::

**Option B**

- Avantage 1
- Vue multi-sources
- Historique long
- Contrainte : complexité

<!-- Message clé : Option A répond aux besoins locaux, Option B aux besoins transverses. -->

---
layout: section-blue
---

# Partie 2
## Titre de la deuxième section (navy)

---
layout: two-cols-header
---

# En-tête partagé entre deux colonnes

Contexte ou description commune aux deux colonnes ci-dessous.

::left::

**Colonne gauche**

Lorem ipsum dolor sit amet, consectetur adipiscing elit.

- Item 1
- Item 2

::right::

**Colonne droite**

Sed do eiusmod tempor incididunt ut labore et dolore.

- Item A
- Item B

---
layout: three-cols
title: Vue en trois colonnes
---

## Collecte

- Source 1
- Source 2
- Source 3
- Source 4

::center::

## Traitement

- Étape 1
- Étape 2
- Étape 3

::right::

## Restitution

- **Interface A**
- Interface B
- Interface C
- Alertes

---
layout: section-grey
---

# Partie 3
## Titre de la troisième section (gris / ardoise)

---
layout: fact
---

# 99,9 %

Disponibilité mesurée sur la période de référence

---
layout: statement
---

# Une affirmation forte et mémorable.

## Sous-titre ou note d'appui optionnel.

---
layout: quote
---

Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.

<small>Attribution — Équipe ou source</small>

<!-- Laisser cette phrase à l'écran quelques secondes. -->

---
layout: center
---

# Message central

Utilisez ce layout pour un chiffre clé, une alerte, ou un point de rupture dans la présentation.

---
layout: image-left
image: /bg-content.jpg
backgroundSize: cover
---

# Image à gauche

Placez un screenshot, un diagramme ou une photo à gauche (`image: /fichier.png`).

- Compatible avec des captures d'écran
- Ou des diagrammes exportés en PNG
- `backgroundSize: contain` pour ne pas recadrer

---
layout: image-right
image: /bg-section-navy.jpg
backgroundSize: cover
---

# Image à droite

Même principe avec `layout: image-right` — le contenu reste à gauche.

- Utile pour les schémas de flux de données
- Ou les captures d'interface annotées

---
layout: full
---

<div style="width:100%;height:100%;display:flex;align-items:center;justify-content:center;background:var(--bull-bg);">
  <div style="text-align:center;font-family:Montserrat,sans-serif;">
    <div style="font-size:1.2rem;color:#ff5539;font-weight:700;margin-bottom:0.5rem">layout: full</div>
    <div style="font-size:0.9rem;opacity:0.5">Plein écran sans padding — pour dashboards, screenshots, démos live.</div>
  </div>
</div>

---
layout: closing
presenter: Prénom Nom
date: Mois Année
---

# Questions ?

contact@exemple.fr

<!-- Rappeler les ressources disponibles. Ouvrir les questions. -->
