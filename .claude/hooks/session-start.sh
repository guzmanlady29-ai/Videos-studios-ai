#!/bin/bash
set -euo pipefail

# Solo ejecutar en sesiones cloud remotas
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo '{"async": true, "asyncTimeout": 300000}'

# Instalar Sistema de Videos Animados
bash "${CLAUDE_PROJECT_DIR:-/home/user/videos-studios-ai}/reinstall-video-skills.sh"
