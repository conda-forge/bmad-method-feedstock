#!/bin/bash
set -euxo pipefail

# Since v7 the bmad-method npm package is built from bmad-code-org/bmad-installer.
# Install production deps from the lockfile; no install scripts, and no
# node_modules/.bin symlinks (the CLI resolves `skills` through require).
npm ci --omit=dev --no-fund --no-audit --ignore-scripts --no-bin-links

node "${RECIPE_DIR}/collect_licenses.mjs"

# Ship the same file set as the npm tarball ("files" in package.json).
INSTALL_DIR="${PREFIX}/lib/node_modules/${PKG_NAME}"
mkdir -p "${INSTALL_DIR}"
cp -R bin src node_modules modules.yaml agents.json messages.yaml \
      package.json README.md LICENSE "${INSTALL_DIR}/"

mkdir -p "${PREFIX}/bin"
cat > "${PREFIX}/bin/bmad-method" << 'WRAPPER'
#!/usr/bin/env bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec node "${SCRIPT_DIR}/../lib/node_modules/bmad-method/bin/bmad-method.js" "$@"
WRAPPER
chmod +x "${PREFIX}/bin/bmad-method"
