# claude-config

Configuration Claude Code de Landry, pour la retrouver dans les sessions cloud (claude.ai/code).

## Contenu
- `CLAUDE.md` : instructions globales (profil, routine de développement, boîte à outils design). Copie de `~/.claude/CLAUDE.md`.
- `agents/` : les agents de la routine de dev (product-owner, ux-designer, designer, architecte, devs, verificateur, testeur-qa, conformite-rgpd, deploiement…). Copie de `~/.claude/agents/`.
- `skills/` : les skills trop lourds pour un import sur claude.ai (plus de 200 fichiers ou 30 Mo). Aujourd'hui : `design-taste-frontend`.
- `setup-cloud.sh` : le script à coller dans le réglage « Setup script » de l'environnement cloud.

## Mettre à jour
1. Modifier les fichiers ici (ou recopier depuis `~/.claude`), commit, push.
2. Dans le script de l'environnement cloud, changer le numéro de version en commentaire. Sans ça, le cache de la machine cloud garde l'ancienne version jusqu'à 7 jours.

## Règle
Jamais de clé API, de mot de passe ou de jeton dans ce repo.
