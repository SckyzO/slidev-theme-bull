---
theme: ./bull
title: Ma présentation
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
## Sous-titre

Équipe · 2026

---
layout: default
---

# Première slide

Commencez ici. Consultez `examples/layouts.md` pour la référence complète des layouts.

---
layout: default
---

# Charger un autre deck

```bash
make layouts   # référence complète des layouts
make pro       # démo tech / observabilité
make fun       # démo Star Wars / Matrix / LOTR
```

Ou avec un fichier custom :

```bash
SLIDES_FILE=mon-fichier.md make up
```
