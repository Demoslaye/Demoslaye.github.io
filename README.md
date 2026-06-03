# Portfolio — Bossou Touré Ibrahim

Site portfolio statique (HTML) : CV, compétences, expériences et projets GitHub.

## Déploiement GitHub Pages

### 1. Se connecter à GitHub (une seule fois)

```bash
gh auth login
```

Choisissez : GitHub.com → HTTPS → Login with browser.

### 2. Publier le site

```bash
cd /Users/macbookair/portfolio-bossou-ibrahim
chmod +x deploy.sh
./deploy.sh
```

### 3. URL du site

Après 1 à 2 minutes :

**https://demoslaye.github.io/**

---

## Mise à jour

Après modification de `index.html` :

```bash
cd /Users/macbookair/portfolio-bossou-ibrahim
git add index.html
git commit -m "Update portfolio"
git push
```

Le site se met à jour automatiquement.
