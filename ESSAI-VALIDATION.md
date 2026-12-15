# Essai image Blender préinstallée — Évolution animale

## Candidat choisi

`Evolution animale/05-pieuvre/V2/rebuild-Astra63/Pieuvre-V2-ASTRA63.blend` est le meilleur test de démarrage : cette scène autonome a déjà été rendue sur Vast.ai, avec une référence de 1 584 images en 377 s et 34 min de location totale. Le poisson V4 n'est pas retenu pour ce test : son ETAT demande de lancer `ANIMER.py` après ouverture, donc ce n'est pas le meilleur `.blend` autonome pour valider l'image cloud.

## Contrôle local effectué

Blender 5.3.0 ouvre le `.blend` Astra63 en arrière-plan. La sonde lit une scène Cycles GPU, 1080×1920, 30 i/s, 8 samples, 2 rebonds, sans flou, images 1–1584; aucune image externe non embarquée n'est détectée. La première tentative de sonde utilisait `Action.fcurves`, qui n'existe plus dans l'API Blender 5.3; la sonde corrigée s'est exécutée sans erreur.

## Essai cloud préparé

- Le workflow GitHub Actions de ce dossier publie `ghcr.io/prisma972/blender-vast:5.3.0-cuda12.4`; après le premier build, ouvrir le pull anonyme GHCR pour Vast.
- Faire un rendu de fumée à 9 images espacées (`--pas 180`) du `.blend` Astra63. Cela vérifie le pull, l'accès SSH, FFmpeg/Blender, le `.blend`, OptiX/Cycles, l'encodage MP4, le rapatriement et la destruction, sans relancer les 1 584 images.
- Fixer `--max-heures 0.5` et `--max-prix 0.60`: garde-fou distant de 30 min et plafond théorique de location de 0,30 $, hors bande passante. Ce plafond est une limite, pas le coût prévu; obtenir le prix de l'offre juste avant la location.
- Comparer la durée jusqu'à Blender prêt avec la référence non préinstallée; conserver `chronometrage-cloud.json`, contrôler la vidéo, puis vérifier `rendu_cloud.py etat` = `Machines : 0`.

L'estimation actuelle de 5 min pour l'image préinstallée est toujours une hypothèse. Aucun test cloud, build d'image ou coût n'a été déclenché dans cette préparation.

## Mesures ajoutées au lanceur

`rendu_cloud.py` sépare maintenant le délai jusqu'à l'état `running`, celui entre `running` et SSH, et le délai total entre location et Blender prêt. Ça permettra de distinguer pull/démarrage, connexion SSH, transfert et vérification de Blender au prochain essai.

## Blocages de l'environnement

Docker Desktop/CLI n'est pas installé. GitHub CLI est présent, mais son compte configuré a un jeton invalide et la résolution DNS de `api.github.com` échoue depuis cette session. Aucun dépôt ou registre n'a donc été créé/poussé et l'image ne peut pas encore être construite ou publiée depuis ce poste.
