#!/bin/bash
# Applique le thème GTK « Monokai-Pro » (~/.local/share/themes/Monokai-Pro) à toutes
# les applications GTK3/GTK4 quand le thème Omarchy est monokai-rain (ou monokai-pro). Avec un autre
# thème, Omarchy a déjà remis Adwaita : on retire seulement l'import GTK4.

GTK4_CSS=$HOME/.config/gtk-4.0/gtk.css
IMPORT='@import url("monokai-pro.css"); /* monokai-pro */'
theme=$(<"$HOME/.local/state/omarchy/current/theme.name") 2>/dev/null

[[ -f $GTK4_CSS ]] && sed -i '/\/\* monokai-pro \*\/$/d' "$GTK4_CSS"

if [[ $theme == "monokai-rain" || $theme == "monokai-pro" ]]; then
  gsettings set org.gnome.desktop.interface gtk-theme "Monokai-Pro"
  mkdir -p "$(dirname "$GTK4_CSS")"
  # Un @import doit précéder toute autre règle : on l'insère en première ligne
  if [[ -s $GTK4_CSS ]]; then sed -i "1i $IMPORT" "$GTK4_CSS"; else echo "$IMPORT" > "$GTK4_CSS"; fi
fi
