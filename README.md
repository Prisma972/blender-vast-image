# Images Blender 5.3 pour Vast.ai

Deux variantes AMD64 publiques, sans scène, voix, clé API ni autre secret :

| Variante | Base | Tag | Statut |
|---|---|---|---|
| Vast base | `vastai/base-image:cuda-12.4.1-auto` | `ghcr.io/prisma972/blender-vast:5.3.0-cuda12.4` | Testée, mais moins rapide que le flux habituel sur un essai |
| CUDA runtime | `nvidia/cuda:12.4.1-runtime-ubuntu22.04` | `ghcr.io/prisma972/blender-vast:cuda-runtime-5.3.0` | Candidate à tester; utilise la même base que le flux habituel |

Le package GHCR et le dépôt source sont publics temporairement pour les essais Vast. Le dépôt publie les deux images avec `GITHUB_TOKEN`; aucun secret n'est stocké dans GitHub.

## Mesures du 15/12/2026

Sur deux smoke tests de 9 images Astra63, même RTX 4090 Vietnam annoncée à 900,8 Mbps descendant :

- Image Vast préinstallée : Blender prêt en 181,6 s; location totale 246 s; estimation runner 0,023 $.
- Image CUDA habituelle avec installation au démarrage : Blender prêt en 141,0 s; location totale 229,9 s; estimation runner 0,021 $.
- Les deux ont rendu et encodé 9 images en 17 s, puis l'instance a été détruite. Le flux habituel a été 40,6 s plus rapide jusqu'à Blender prêt sur cet essai.

La taille de manifest de la première image est 6,13 Go compressée, mais la comparaison des digests donne 33/33 couches identiques à la base Vast et un delta custom d'environ 0,50 Go. Le cache hôte est fréquent, pas garanti; la taille totale ne correspond pas toujours au volume tiré. La nouvelle variante NVIDIA runtime teste si la base du flux habituel conserve son avantage de cache avec Blender préinstallé.

## Build

Le workflow `.github/workflows/publish-image.yml` publie les tags ci-dessus sur les pushes de `Dockerfile*` ou un lancement manuel.

## Commandes de diagnostic

Voir les offres avant de louer, avec mesure des débits annoncés :

```powershell
python "F:/Claude Cowork/_rendu-cloud/rendu_cloud.py" offres --inet-down-min 800 --inet-up-min 100 --max-prix 0.60
```

Smoke test d'une image déjà équipée :

```powershell
python "F:/Claude Cowork/_rendu-cloud/rendu_cloud.py" rendre "<scene.blend>" `
  --pas 180 --max-prix 0.60 --max-heures 0.5 `
  --inet-down-min 800 --demarrage-timeout-min 8 `
  --image "ghcr.io/prisma972/blender-vast:cuda-runtime-5.3.0" --preinstalle --go
```

Un `--go` par location reste obligatoire. Le timeout de démarrage détruit l'instance si SSH n'est pas prêt à temps.
