#!/usr/bin/env bash
# Aperçu du thème Plymouth dans une fenêtre (renderer X11 via XWayland), sans redémarrer.
# Usage : ./preview.sh [secondes]   (défaut 10). Demande sudo.
set -uo pipefail
DUREE=${1:-10}
XAUTH=${XAUTHORITY:-$HOME/.Xauthority}

sudo -v || exit 1
sudo plymouth quit 2>/dev/null
sudo env DISPLAY="${DISPLAY:-:0}" XAUTHORITY="$XAUTH" plymouthd --tty=/dev/tty63
sudo plymouth --show-splash
for ((i = 0; i <= DUREE; i++)); do
  sudo plymouth --update="test$i"
  sudo plymouth system-update --progress=$((i * 100 / DUREE)) 2>/dev/null
  sleep 1
done
# Pour voir aussi l'écran de mot de passe (LUKS), décommente :
# sudo plymouth ask-for-password --prompt="Mot de passe" >/dev/null
sudo plymouth quit
