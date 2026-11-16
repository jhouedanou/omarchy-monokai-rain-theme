#!/usr/bin/env bash
# Installe les extras du thème Monokai Rain : thème GTK3/GTK4, hook Omarchy,
# lanceur FileZilla et styles Firefox. Sans sudo. Les fichiers existants sont
# sauvegardés en *.bak.<date> avant d'être remplacés.
# Usage : ./install-extras.sh [--no-firefox]
set -euo pipefail
cd "$(dirname "$0")"
STAMP=$(date +%s)

put() { # put <source> <destination>
  mkdir -p "$(dirname "$2")"
  if [[ -e $2 ]] && ! cmp -s "$1" "$2"; then cp -a "$2" "$2.bak.$STAMP"; fi
  cp "$1" "$2"
  echo "installé : $2"
}

# Thème GTK3 (aussi suivi par les applications Qt via QT_QPA_PLATFORMTHEME=gtk3)
put gtk-3.0/gtk.css     "$HOME/.local/share/themes/Monokai-Pro/gtk-3.0/gtk.css"
put gtk-3.0/index.theme "$HOME/.local/share/themes/Monokai-Pro/index.theme"
# Couleurs GTK4/libadwaita, importées dans gtk.css par le hook
put gtk-4.0/monokai-pro.css "$HOME/.config/gtk-4.0/monokai-pro.css"
# Hook : applique le thème GTK quand le thème Omarchy est monokai-rain
put hooks/gtk-monokai-pro.sh "$HOME/.config/omarchy/hooks/theme-set.d/gtk-monokai-pro.sh"
chmod +x "$HOME/.config/omarchy/hooks/theme-set.d/gtk-monokai-pro.sh"
# FileZilla garde le thème même avec un autre thème Omarchy
if command -v filezilla >/dev/null; then
  put applications/filezilla.desktop "$HOME/.local/share/applications/filezilla.desktop"
fi

# Firefox : tous les profils trouvés
if [[ ${1:-} != "--no-firefox" ]]; then
  for root in "$HOME/.config/mozilla/firefox" "$HOME/.mozilla/firefox"; do
    [[ -d $root ]] || continue
    for profile in "$root"/*/; do
      [[ -f ${profile}prefs.js ]] || continue
      put firefox/userChrome.css  "${profile}chrome/userChrome.css"
      put firefox/userContent.css "${profile}chrome/userContent.css"
      if ! grep -qs 'legacyUserProfileCustomizations.stylesheets' "${profile}user.js"; then
        cat firefox/user.js >> "${profile}user.js"
        echo "pref ajoutée : ${profile}user.js"
      fi
    done
  done
  echo "Redémarre Firefox pour voir le thème."
fi

"$HOME/.config/omarchy/hooks/theme-set.d/gtk-monokai-pro.sh" || true
echo "Terminé. Les applications GTK prennent le thème à leur prochain lancement."
