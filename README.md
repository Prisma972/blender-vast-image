# Image Blender 5.3 pour Vast.ai

Image basée sur le tag officiel `vastai/base-image:cuda-12.4.1-auto`, avec Blender 5.3.0, FFmpeg et les bibliothèques Linux installés. Le workflow GitHub Actions construit l'image AMD64 et la publie dans GHCR avec `GITHUB_TOKEN`; aucun secret n'est stocké dans le dépôt.

## Image

```text
ghcr.io/prisma972/blender-vast:5.3.0-cuda12.4
```

Vast doit pouvoir télécharger l'image. Le package GHCR sera rendu public après le premier build afin que le pull n'ait pas besoin d'un jeton registry. Le dépôt source peut rester privé; l'image ne contient que des logiciels génériques, pas de scène, de voix ou de secret.

## Build

Le workflow `.github/workflows/publish-image.yml` se déclenche sur les changements de Dockerfile/workflow sur `main`, ou manuellement. Il pousse les tags `5.3.0-cuda12.4` et `latest`.

## Vérifier avec le lanceur

Après le build et l'ouverture du package GHCR au pull anonyme, utiliser :

```powershell
python "F:/Claude Cowork/_rendu-cloud/rendu_cloud.py" estimer "<scene.blend>" --image "ghcr.io/prisma972/blender-vast:5.3.0-cuda12.4" --preinstalle
```

Puis le rendu est lancé uniquement avec le feu vert par rendu. Le smoke test Astra63 préparé est décrit dans [ESSAI-VALIDATION.md](ESSAI-VALIDATION.md).
