#!/usr/bin/env bash
# Calcula la versión compartida por los releases de Android (APK) y Tizen (.wgt).
#
# La secuencia se guarda en tags internos osmtwich-version-vX.Y.Z para ignorar
# tags históricos vX.Y.Z. La regla es:
# 4.0.0 -> 4.1.0 -> ... -> 4.9.0 -> 5.0.0 -> 5.1.0 ...
#
# Ambos workflows comparten el mismo tag interno para un mismo commit.
set -euo pipefail

START="${VERSION_START:-4.0.0}"
SEQUENCE_TAG_RE='^osmtwich-version-v[0-9]+\.[0-9]+\.[0-9]+$'
HEAD_SHA="$(git rev-parse HEAD)"

EXISTING="$(git tag --points-at "$HEAD_SHA" | grep -E "$SEQUENCE_TAG_RE" | sed 's/^osmtwich-version-v//' | sort -V | tail -n1 || true)"

if [ -n "$EXISTING" ]; then
  VERSION="$EXISTING"
  echo "Reutilizando la versión interna de este commit: $VERSION" >&2
else
  LAST="$(git tag --list 'osmtwich-version-v*' | grep -E "$SEQUENCE_TAG_RE" | sed 's/^osmtwich-version-v//' | sort -V | tail -n1 || true)"
  if [ -z "$LAST" ]; then
    VERSION="$START"
  else
    IFS=. read -r MA MI PA <<< "$LAST"
    if [ "$MI" -ge 9 ]; then
      MA=$((MA + 1))
      MI=0
    else
      MI=$((MI + 1))
    fi
    PA=0
    VERSION="$MA.$MI.$PA"
  fi

  # VERSION_START actúa como piso para iniciar la nueva secuencia en 4.0.0.
  if [ "$(printf '%s\n%s\n' "$START" "$VERSION" | sort -V | tail -n1)" != "$VERSION" ]; then
    VERSION="$START"
  fi
  echo "Última versión de la secuencia: ${LAST:-ninguna} -> nueva versión: $VERSION" >&2
fi

if [ -n "${GITHUB_ENV:-}" ]; then
  echo "APP_VERSION=$VERSION" >> "$GITHUB_ENV"
fi
echo "$VERSION"
