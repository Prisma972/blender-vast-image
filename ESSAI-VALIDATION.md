# Essais de démarrage Blender — Évolution animale

## Scène

`Evolution animale/05-pieuvre/V2/rebuild-Astra63/Pieuvre-V2-ASTRA63.blend` est autonome et a déjà été rendu sur Vast.ai. Il contient 1 584 images 1080×1920, Cycles GPU, OptiX, 8 samples, 2 rebonds et aucun fichier externe non embarqué. Le poisson V4 est écarté ici, car son ETAT demande d'exécuter `ANIMER.py` après ouverture.

## Variantes publiées et taille

- `ghcr.io/prisma972/blender-vast:5.3.0-cuda12.4` étend `vastai/base-image:cuda-12.4.1-auto`.
- Le manifeste GHCR fait 6,13 Go compressés; comparaison de digests : 33/33 couches Vast identiques et environ 0,50 Go de delta applicatif.
- `Dockerfile` installe déjà Blender/FFmpeg et les dépendances en nettoyant les caches apt et l'archive dans les mêmes couches.
- Une variante basée sur `nvidia/cuda:12.4.1-runtime-ubuntu22.04` est en préparation sous `Dockerfile.cuda-runtime`; elle doit être construite et testée avant toute décision.

La taille totale du manifeste ne prouve pas que l'hôte a transféré toutes les couches. Vast dit que les couches des bases communes sont souvent pré-cachées; ce cache varie par hôte.

## Mesures du 15/12/2026

Les deux locations réussies ont choisi une offre RTX 4090 Vietnam annoncée à 900,8 Mbps descendant / 896,2 Mbps montant, sous le plafond de 0,60 $/h. Chaque smoke test a rendu 9 images espacées, encodé en H.264 puis détruit l'instance.

| Chemin | Location → running | running → SSH | Transfert scene/scripts | Vérification/installation | Location → Blender prêt | Total location | Calcul+encodage |
|---|---:|---:|---:|---:|---:|---:|---:|
| Image Vast préinstallée | 130,5 s | 12,8 s | 33,1 s | 5,2 s | 181,6 s | 246,0 s | 17 s |
| Image CUDA habituelle + installation | 34,2 s | 5,1 s | 31,2 s | 70,5 s | 141,0 s | 229,9 s | 17 s |

Sur cet échantillon, le flux habituel est 40,6 s plus rapide jusqu'à Blender prêt. L'image préinstallée ne devient donc pas le défaut. Le rapport complet est dans chaque `chronometrage-cloud.json`. Les deux MP4 contiennent bien 9 images en 1080×1920. NVENC est indisponible sur l'hôte; l'encodage est passé par libx264.

Le premier essai de l'image Vast (instance `66046563`, Afrique du Sud) est resté en `loading`; il a été arrêté puis détruit. Il n'a pas rendu. Cette première offre n'enregistrait pas ses débits réseau; pas de comparaison possible sur cet essai.

## Instrumentation

`rendu_cloud.py offres --inet-down-min 800` prévisualise les offres et affiche les débits annoncés. `rendre` journalise maintenant ces débits, l'image, les temps jusqu'à `running`/SSH/Blender prêt et les erreurs de démarrage. `--demarrage-timeout-min` permet d'arrêter et détruire une instance qui reste bloquée avant SSH. Les valeurs par défaut de filtre réseau demeurent 200/100 Mbps.

## Prochaines validations

1. Construire/publier le tag CUDA runtime depuis `Dockerfile.cuda-runtime`.
2. Smoke test à 9 images avec `--inet-down-min 800 --demarrage-timeout-min 8 --max-heures 0.5 --max-prix 0.60`.
3. Comparer le délai réel jusqu'à Blender prêt et le coût estimé. Ne changer le défaut qu'après une mesure répétée.

Le dépôt [Prisma972/blender-vast-image](https://github.com/Prisma972/blender-vast-image) est public temporairement pour ces essais; il ne contient que le Dockerfile, le workflow et cette documentation. Docker Desktop/CLI est absent du PC principal; `pc2` ne résout toujours pas son nom SSH. Les builds sont donc faits via GitHub Actions.
