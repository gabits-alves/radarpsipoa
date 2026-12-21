#!/bin/zsh -l
# Roda a atualização semanal do Radar Psi POA com o Claude Code e avisa no Mac.
set -u
cd "$(dirname "$0")/.." || exit 1
mkdir -p logs
LOG="logs/$(date +%F).log"

if ! command -v claude >/dev/null 2>&1; then
  echo "claude não encontrado no PATH" >> "$LOG"
  osascript -e 'display notification "O comando claude não foi encontrado." with title "Radar Psi POA"'
  exit 1
fi

claude -p "/radar-semanal" --output-format text >> "$LOG" 2>&1
STATUS=$?

if [ $STATUS -eq 0 ]; then
  osascript -e 'display notification "Atualização concluída. Veja o relatório em relatorios/." with title "Radar Psi POA"'
else
  osascript -e 'display notification "A atualização falhou. Veja o log em logs/." with title "Radar Psi POA"'
fi
exit $STATUS
