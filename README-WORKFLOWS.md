# Workflows de OsmTwich

## Publicación web (GitHub Pages)

La web se publica automáticamente desde `main /docs` mediante
`.github/workflows/deploy-pages.yml`. El workflow también se puede ejecutar
manualmente desde **Actions → Deploy GitHub Pages → Run workflow**.

## Builds para Samsung Tizen y Android

- `build-wgt.yml`: empaqueta el `index.html` raíz y genera el archivo WGT.
- `build-apk.yml`: empaqueta el `index.html` raíz dentro del APK Android.

Ambos workflows se ejecutan al actualizar el código de la aplicación en
`main` o manualmente desde **Actions**. Los artefactos y releases quedan
disponibles en GitHub.

## GitHub Pages

En **Settings → Pages**, selecciona **GitHub Actions** como método de
publicación. El workflow publica el contenido de la carpeta `docs/`.
