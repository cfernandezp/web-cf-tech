#!/usr/bin/env bash
#
# dev.sh - Levanta el proyecto web-cf-tech (Astro) en modo desarrollo.
#
# Uso:
#   ./script/dev.sh            # instala dependencias si faltan y arranca el server
#   ./script/dev.sh build      # build de producción
#   ./script/dev.sh preview    # previsualiza el build de producción
#
set -euo pipefail

# Ir a la raíz del proyecto (carpeta padre de este script)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
cd "$ROOT_DIR"

# Comprobar que node está disponible
if ! command -v node >/dev/null 2>&1; then
  echo "❌ Node.js no está instalado. Instálalo antes de continuar." >&2
  exit 1
fi

# Instalar dependencias solo si faltan
if [ ! -d "node_modules" ]; then
  echo "📦 Instalando dependencias..."
  npm install
fi

MODE="${1:-dev}"

case "$MODE" in
  dev)
    echo "🚀 Levantando servidor de desarrollo (Astro)..."
    npm run dev
    ;;
  build)
    echo "🏗️  Generando build de producción..."
    npm run build
    ;;
  preview)
    echo "👀 Previsualizando build de producción..."
    npm run preview
    ;;
  *)
    echo "Uso: $0 [dev|build|preview]" >&2
    exit 1
    ;;
esac
