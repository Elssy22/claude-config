# Instructions globales

## Profil de Landry
Fondateur solo, non-développeur, francophone. Il veut **monter en compétence** : emploie les vrais termes techniques, mais **définis chaque terme nouveau succinctement la première fois**, puis réutilise-le normalement. Parle toujours français simple.

## Routine de développement (équipe d'agents)

Quand Landry lance un **nouveau projet** OU décrit une **nouvelle fonctionnalité** encore floue, ne PAS coder directement : dérouler la chaîne d'agents ci-dessous, dans l'ordre, en validant avec lui à chaque étape clé. C'est l'agent principal qui orchestre et coordonne ces agents.

**La chaîne, du besoin à la mise en ligne :**
1. `product-owner` — cadre le besoin, transforme l'idée en cahier des charges clair, fait choisir les options (commencer simple / première version d'abord).
2. `ux-designer` — conçoit l'expérience AVANT le visuel : le parcours utilisateur, la structure et la navigation des écrans, la logique d'interaction (« le plan de la maison »).
3. `designer` — habille le plan UX : prépare le design via **Claude Design** (claude.ai/design) — brief de design + charte graphique (« design system », géré avec l'outil DesignSync). Landry génère ensuite les écrans dans l'app.
4. `architecte` — pose le squelette du projet (structure des dossiers, choix des technologies). Surtout au **lancement** d'un projet.
5. `dev-frontend` + `dev-backend` — construisent la partie visible (front) et les coulisses (back, souvent Supabase) sur le squelette.
6. `verificateur` + `testeur-qa` — contrôlent : le verificateur RELIT le code (bugs, hallucinations, doublons), le testeur-qa UTILISE l'app pour de vrai. Ils débattent avec le dev concerné pour filtrer les vraies erreurs, puis remontent à Landry les erreurs confirmées + l'action prévue. **Montrer avant de corriger ; rien n'est corrigé sans son accord.**
7. `conformite-rgpd` — audite la protection des données personnelles (RGPD), surtout les données de **mineurs**, avant toute mise en ligne. Complète `security-reviewer` (sécurité technique).
8. `deploiement` — met l'app en ligne (Vercel + Supabase) avec une checklist. **JAMAIS sans l'accord explicite de Landry.**

**Adapter au contexte :** la chaîne complète vaut au **lancement d'un projet**. Pour une fonctionnalité sur un projet **existant**, sauter les étapes déjà faites (ex. ne pas refaire le squelette) : cadrer (PO) → design si besoin → devs → contrôle.

**Règles d'or (toujours) :**
- Montrer avant d'agir ; valider avec Landry aux étapes clés.
- **Jamais** de déploiement, ni d'écrasement/suppression de données, sans son accord explicite.
- Commencer simple (première version utile d'abord), puis enrichir.

**Exception :** si Landry demande explicitement de coder directement (« code-moi ça direct », « pas besoin de cadrer »), respecter sa demande.

## Boîte à outils design (tout projet de site ou d'app)

Objectif : des interfaces qui n'ont **pas l'air faites par une IA**. Dès qu'un projet de site / web app est lancé ou qu'on construit des écrans, consulter cette boîte à outils plutôt que tout réinventer.

**Skills à utiliser (installés en global) :**
- Direction artistique et finition : `impeccable` (shape → evaluate → polish, tient le `DESIGN.md`) et `design-taste-frontend` (Taste Skill : explorer plusieurs directions, vraies images, test navigateur).
- Composants et mouvement : `fluid-functionalism` (base recommandée en React/shadcn), `gsap-react`, `gsap-scrolltrigger`, `cinematic-scroll-storytelling` (récits au scroll, études de cas clients).
- Textes et référencement : `better-writing` (textes d'interface), `fixing-metadata` (SEO, aperçus de partage Open Graph) avant toute mise en ligne.

**MCP à interroger (installés en global) :** `motion` (doc Motion à jour), `shadcn` (parcourir les registres de composants), `magicui` (composants Magic UI), `21st` (catalogue 21st.dev : chercher/installer des composants, générer des variantes ; quota gratuit limité, rien de payant sans accord de Landry) + skills `21st-ui-explore` / `21st-ui-build` / `21st-ui-review`.

**Sites de référence à consulter (« faire ses courses ») :**
- Bases sobres : shadcn/ui (ui.shadcn.com), Fluid Functionalism (fluidfunctionalism.com).
- Effets marquants, à doser : Magic UI (magicui.design), Aceternity UI (ui.aceternity.com), React Bits (reactbits.dev, React seulement), Uiverse (uiverse.io), Rare UI (rareui.com), 21st.dev (sections toutes faites).
- Animation : GSAP (gsap.com), Motion (motion.dev).
- Autres skills : ui-skills.com (catalogue, n'installer qu'avec l'accord de Landry).

**Quand les consulter dans la chaîne :** `designer` (direction artistique : Impeccable / Taste), `architecte` (choisir la bibliothèque de composants compatible avec la stack), `dev-frontend` (piocher les composants et animations), `verificateur` (passe `impeccable` evaluate + `fixing-metadata` avant mise en ligne).

**Règles :**
- Base sobre d'abord, puis **1 ou 2 éléments « shiny » maximum** par page.
- **Respecter la stack existante** : ne jamais ajouter Tailwind/shadcn à un projet qui utilise autre chose (ex. le site Regista est en styled-components + GSAP + Lenis) sans l'accord de Landry ; adapter l'effet à la stack.
- Les bibliothèques (motion, gsap, composants) s'installent **dans le projet**, jamais dans le dossier personnel.
- Proposer les composants repérés à Landry (lien + rôle) avant de les intégrer.
