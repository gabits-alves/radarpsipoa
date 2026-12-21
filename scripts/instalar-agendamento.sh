#!/bin/zsh
# Agenda a atualização do Radar para toda segunda às 9h (horário do Mac).
# Rode uma vez, de dentro da pasta do repositório: zsh scripts/instalar-agendamento.sh
set -e
REPO="$(cd "$(dirname "$0")/.." && pwd)"
LABEL="br.com.radarpsipoa.semanal"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"
chmod +x "$REPO/scripts/rodar-radar.sh"
mkdir -p "$HOME/Library/LaunchAgents"

cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$LABEL</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/zsh</string>
    <string>-l</string>
    <string>$REPO/scripts/rodar-radar.sh</string>
  </array>
  <key>StartCalendarInterval</key>
  <dict>
    <key>Weekday</key><integer>1</integer>
    <key>Hour</key><integer>9</integer>
    <key>Minute</key><integer>0</integer>
  </dict>
  <key>StandardOutPath</key><string>$REPO/logs/launchd.log</string>
  <key>StandardErrorPath</key><string>$REPO/logs/launchd.log</string>
</dict>
</plist>
EOF

mkdir -p "$REPO/logs"
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$PLIST"
echo "Agendado: toda segunda às 9h. Para rodar agora: launchctl kickstart gui/$(id -u)/$LABEL"
echo "Para desfazer: launchctl bootout gui/$(id -u)/$LABEL && rm \"$PLIST\""
