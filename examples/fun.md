---
theme: ../bull
title: L'Art de la Présentation — Une Saga Épique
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

# L'Art de la Présentation
## Une saga épique en trois parties

Bull Delivery Team · Loin, très loin dans la galaxie

<!-- Notes : "Il y a bien longtemps, dans une salle de réunion très lointaine..." -->

---
layout: section
---

# Partie I
## L'Empire des slides

<!-- La Force est avec nous. -->

---
layout: default
---

# Une galaxie de fonctionnalités

La Force du thème Bull est **puissante et équilibrée**, comme Anakin Skywalker avant le côté obscur.

- **Côté lumineux** : layouts propres, typographie lisible, dark mode élégant
- **Côté obscur** : `code inline` bien visible, tableaux précis
- **L'Équilibre** : un thème qui fonctionne en démo comme en production

> *"Fais-le. Ou ne le fais pas. Il n'y a pas d'essai."*  — Yoda

<!-- Insister sur le point 2 — les Padawans oublient toujours le code inline. -->

---
layout: default
---

# Ordre des Jedi — Registre des membres

| Personnage | Rang | Spécialité | Statut |
|---|---|---|---|
| Obi-Wan Kenobi | Maître Jedi | Négociation, combat | ✅ Actif |
| Anakin Skywalker | Chevalier | Pilotage, colère | ⚠️ Instable |
| Yoda | Grand Maître | Tout | ✅ Actif |
| Luke Skywalker | Padawan → Maître | Espoir | ✅ Actif |

<!-- Demander si quelqu'un connaît la différence entre Padawan et Chevalier avant d'expliquer. -->

---
layout: default
---

# Déploiement vers la planète Naboo

Séquence d'activation du bouclier en trois étapes :

```bash {1|2|3}
# Étape 1 : authentification Jedi
./force-auth.sh --midichlorians 20000

# Étape 2 : déploiement sur Naboo
kubectl apply -f deathstar-killer.yaml --namespace rebellion

# Étape 3 : vérification de l'Étoile de la Mort
curl -s http://deathstar.local/status | jq '.reactor.status'
```

<!-- Démontrer en live si possible — "C'est un piège !" si ça plante. -->

---
layout: two-cols
title: Jedi vs Sith — Comparaison technique
---

**Côté Lumineux (Jedi)**

- Sabre laser bleu ou vert
- Méditation quotidienne
- Vœu de non-attachement
- `force.use("télékinésie")`
- Rétention courte (~800 ans avec Yoda)

::right::

**Côté Obscur (Sith)**

- Sabre laser rouge obligatoire
- Colère comme carburant
- Règle de deux : maître + apprenti
- `force.use("éclair")`
- Scalabilité illimitée (Empire)

<!-- Message clé : le Côté Lumineux répond aux besoins locaux, le Côté Obscur à la montée en charge. -->

---
layout: section-blue
---

# Partie II
## Pilule rouge ou pilule bleue ?

---
layout: two-cols-header
---

# Choisissez votre réalité

Morpheus vous présente l'offre. Vous avez 10 secondes pour décider.

::left::

**Pilule Bleue** 🔵

L'histoire se termine. Vous vous réveillez dans votre lit et vous croyez ce que vous voulez croire.

- Réunions en présentiel
- PowerPoint 2003
- Polices Comic Sans

::right::

**Pilule Rouge** 🔴

Vous restez au Pays des Merveilles et je vous montre jusqu'où va le terrier du lapin.

- Slidev + Docker
- Dark mode
- Laser pointer intégré

---
layout: three-cols
title: Architecture de la Matrice
---

## Agents

- Agent Smith ×∞
- Infiltration totale
- Costume gris
- `Ctrl+Alt+Del`

::center::

## Résistance

- Néo (The One)
- Morpheus
- Trinity
- Le vaisseau *Nebuchadnezzar*

::right::

## Machines

- **Machines Sentinelles**
- Alimentées par les humains
- 99,9 % de disponibilité
- Zion en option

---
layout: section-grey
---

# Partie III
## On ne marche pas simplement vers Mordor

---
layout: fact
---

# 3 000 ans

Durée pendant laquelle l'Anneau Unique a attendu au fond de l'Anduin avant d'être trouvé par Déagol

---
layout: statement
---

# On ne marche pas simplement dans une salle de réunion sans un thème Slidev correct.

## — Boromir, à la Communauté de l'Anneau (version IT)

---
layout: quote
---

Tout ce que nous avons à décider, c'est ce que nous faisons du temps qui nous est imparti.

<small>Gandalf le Gris — La Communauté de l'Anneau</small>

<!-- Laisser cette phrase à l'écran quelques secondes. Elle résume l'objectif de toute présentation. -->

---
layout: center
---

# **"Tu ne passeras pas !"**

Utilisez `layout: center` quand votre message mérite toute l'attention de la salle.  
Gandalf l'a bien compris sur le pont de Khazad-dûm.

---
layout: image-left
image: /bg-content.jpg
backgroundSize: cover
---

# Image à gauche

Placez ici un screenshot Grafana, un diagramme d'architecture, ou une photo de l'équipe devant le Mordor.

- `image: /mon-fichier.png`
- `backgroundSize: contain` pour ne pas recadrer
- Compatible dark mode automatiquement

---
layout: image-right
image: /bg-section-navy.jpg
backgroundSize: cover
---

# Image à droite

*"Même les plus petits peuvent changer le cours du futur."*  — Galadriel

Utile pour un schéma de flux de données ou une capture d'interface annotée au Mithril.

---
layout: full
---

<div style="width:100%;height:100%;display:flex;align-items:center;justify-content:center;background:var(--bull-bg);">
  <div style="text-align:center;font-family:Montserrat,sans-serif;">
    <div style="font-size:3rem;margin-bottom:1rem">🧙</div>
    <div style="font-size:1.2rem;color:#ff5539;font-weight:700;margin-bottom:0.5rem">layout: full — plein écran sans padding</div>
    <div style="font-size:0.9rem;opacity:0.5">Idéal pour un dashboard Grafana, une démo live, ou une carte de la Terre du Milieu.</div>
  </div>
</div>

---
layout: closing
presenter: Bull Delivery Team
date: Loin, très loin · 2026
---

# May the Force be with you.

formation@bull.net

<!-- "C'est ainsi que la liberté meurt... sous des tonnerre d'applaudissements." — Padmé -->
