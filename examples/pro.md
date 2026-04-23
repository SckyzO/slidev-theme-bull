---
theme: ../bull
title: Observabilité & Architecture Cloud-Native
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

# Observabilité Cloud-Native
## Metrics, Logs, Traces — et tout ce qui se passe entre les deux

Bull Delivery Team · 2026

<!-- Notes : Commencer par demander combien de personnes ont déjà poussé directement en prod un vendredi soir. -->

---
layout: section
---

# Partie I
## L'art de savoir ce qui se passe

---
layout: default
---

# Pourquoi l'observabilité ?

Sans observabilité, debugger en production c'est comme **lire la mémoire RAM à la lampe torche**.

- **Métriques** : ce qui se passe en chiffres (`cpu_usage`, `request_rate`, `error_budget`)
- **Logs** : ce qui s'est passé en texte — et pourquoi `grep` reste ton meilleur ami
- **Traces** : le chemin complet d'une requête, de `nginx` jusqu'au `SELECT` qui traîne

> *Les trois piliers de l'observabilité. Ou comme on dit dans le métier : metrics, logs, et "pourquoi ça marche en staging pas en prod ?"*

<!-- Rappeler que l'observabilité n'est pas du monitoring — c'est la capacité à poser des questions auxquelles on n'a pas encore pensé. -->

---
layout: default
---

# Stack d'observabilité — Inventaire

| Composant | Rôle | Port | Statut |
|---|---|---|---|
| Prometheus | Scraping & stockage métriques | `:9090` | ✅ Running |
| Grafana | Dashboards & alertes visuelles | `:3000` | ✅ Running |
| Loki | Agrégation de logs | `:3100` | ✅ Running |
| Tempo | Traces distribuées (Jaeger-compatible) | `:4317` | ⚠️ Beta |
| Alertmanager | Routage & déduplication alertes | `:9093` | ✅ Running |

<!-- "Si votre Alertmanager n'a jamais envoyé une alerte à 3h du matin, c'est soit que tout va bien, soit que les alertes sont mal configurées." -->

---
layout: default
---

# PromQL — Les requêtes qui sauvent des vies

Du plus simple au plus utile, en trois étapes :

```text {1|2|3}
# Taux d'erreur HTTP sur 5 minutes
rate(http_requests_total{status=~"5.."}[5m])

# Latence p99 par service
histogram_quantile(0.99, sum by(le, service)(rate(http_duration_bucket[5m])))

# Error budget restant (SLO 99.9%)
1 - (sum(rate(errors[30d])) / sum(rate(requests[30d])))
```

<!-- Montrer en live dans Grafana si disponible. La troisième requête est celle que le management attend vraiment. -->

---
layout: two-cols
title: Monolithe vs Microservices
---

**🧱 Monolithe**

- Un seul binaire à déployer
- Debug simple : un seul stack trace
- Scaling : vertical uniquement
- Temps de build : `17min 42s` ☕
- `git blame` : tu sais qui appeler

::right::

**🔬 Microservices**

- 47 services à orchestrer
- Debug : "distributed tracing or cry"
- Scaling : horizontal, par service
- Temps de build : `17min 42s` × 47 ☕☕
- `git blame` : bonne chance

<!-- Message clé : ni l'un ni l'autre n'est "la bonne réponse" — c'est un curseur, pas un interrupteur. -->

---
layout: section-blue
---

# Partie II
## CI/CD : Pousser du code sans transpirer

---
layout: two-cols-header
---

# Pipeline CI/CD — Avant / Après

*"It works on my machine"* vs *"It works everywhere, every time"*

::left::

**❌ Avant**

- Tests : "on verra en prod"
- Déploiement : `scp` à la main
- Rollback : `Ctrl+Z` + prière
- Monitoring post-deploy : aucun
- MTTR : 4h en moyenne

::right::

**✅ Après**

- Tests : lint + unit + e2e + security scan
- Déploiement : `git push` → prod en 8min
- Rollback : `kubectl rollout undo` en 30s
- Monitoring : alertes Grafana actives
- MTTR : 12min en moyenne

---
layout: three-cols
title: Anatomie d'un pipeline solide
---

## 🔍 Build & Test

- Lint (`eslint`, `golangci`)
- Tests unitaires
- Tests d'intégration
- Coverage > 80 %
- `docker build --no-cache`

::center::

## 🔒 Security

- **SAST** (SonarQube)
- Scan dépendances (Trivy)
- Secrets detection
- Image signing (cosign)
- CVE threshold enforced

::right::

## 🚀 Deploy

- **Staging** auto sur PR
- Smoke tests post-deploy
- **Prod** sur merge `main`
- Canary 5 % → 100 %
- Alertes 15min post-deploy

---
layout: section-grey
---

# Partie III
## Bonnes pratiques & pièges classiques

---
layout: fact
---

# 42 min

Temps moyen pour détecter une anomalie sans observabilité vs **4 min** avec des alertes correctement configurées

---
layout: statement
---

# Un dashboard que personne ne regarde ne sert à personne.

## L'observabilité utile commence par les bonnes questions, pas par les bons outils.

---
layout: quote
---

Premature optimization is the root of all evil.

<small>Donald Knuth — The Art of Computer Programming, 1974</small>

<!-- Laisser 5 secondes. Puis ajouter : "...mais ignorer les perfs en prod, c'est le diable en personne." -->

---
layout: center
---

# **`kubectl apply -f solution.yaml`**

Si seulement c'était aussi simple.  
Mais avec les bons outils, la bonne stack, et des dashboards lisibles — **ça l'est presque**.

---
layout: image-left
image: /bg-content.jpg
backgroundSize: cover
---

# Capture de dashboard

Insérez ici un screenshot Grafana, un schéma d'architecture, ou un diagramme de flux.

- `image: /mon-dashboard.png`
- `backgroundSize: contain` pour ne pas rogner
- Les annotations restent lisibles en dark mode

---
layout: image-right
image: /bg-section-navy.jpg
backgroundSize: cover
---

# Architecture cible

Décrivez ici votre architecture à côté d'un schéma ou d'une capture d'écran.

- Flux de données de gauche à droite
- Chaque service annoté avec son rôle
- SLA et dépendances critiques identifiés

---
layout: full
---

<div style="width:100%;height:100%;display:flex;align-items:center;justify-content:center;background:var(--bull-bg);">
  <div style="text-align:center;font-family:'Roboto Mono',monospace;">
    <div style="font-size:0.85rem;color:#ff5539;text-align:left;line-height:2">
      <span style="opacity:0.4">$</span> make deploy ENV=production<br/>
      <span style="opacity:0.4">▶</span> Running 147 tests... <span style="color:#22c55e">✓ passed</span><br/>
      <span style="opacity:0.4">▶</span> Security scan... <span style="color:#22c55e">✓ 0 CVE critical</span><br/>
      <span style="opacity:0.4">▶</span> Building image... <span style="color:#22c55e">✓ sha256:a3f9c1</span><br/>
      <span style="opacity:0.4">▶</span> Deploying canary 5%... <span style="color:#22c55e">✓ healthy</span><br/>
      <span style="opacity:0.4">▶</span> Promoting to 100%... <span style="color:#22c55e">✓ done</span><br/>
      <span style="opacity:0.4">▶</span> <span style="color:#22c55e">Deployed in 7m 34s. Have a nice day. 🚀</span>
    </div>
  </div>
</div>

<!-- Ce slide est l'objectif. Tout le reste de la présentation explique comment y arriver. -->

---
layout: closing
presenter: Bull Delivery Team
date: 2026
---

# Des questions ?

formation@bull.net

<!-- "Il n'y a pas de question stupide. Sauf 'est-ce qu'on peut faire ça en Excel ?'" -->
