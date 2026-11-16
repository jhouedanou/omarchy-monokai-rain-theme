# Monokai Rain — thème Omarchy

Thème sombre pour [Omarchy](https://omarchy.org/) : fond noir, palette inspirée de Monokai Pro
(jaune `#ffd866`, rose `#ff6188`, orange `#fc9867`, vert `#a9dc76`, cyan `#78dce8`, violet `#ab9df2`)
et un papier peint « pluie de code » aux six couleurs de la palette.

![Aperçu](preview.png)

## Installation

    omarchy theme install https://github.com/jhouedanou/omarchy-monokai-rain-theme

Le thème apparaît sous le nom **Monokai Rain**. Il fournit :

| Fichier | Rôle |
|---|---|
| `colors.toml` | Palette du thème (terminaux, barre, menus, bordures Hyprland…) |
| `shell.toml` | Barre, notifications, écran de verrouillage et menus de l'Omarchy shell |
| `icons.theme` | Icônes `Yaru-yellow` |
| `backgrounds/0-monokai-rain.png` | Papier peint principal (2560×1600) |
| `alacritty.toml`, `foot.ini`, `kitty.conf` | Couleurs des terminaux, avec un fond plus transparent (0.33) en mode Glassy |

> Omarchy ignore les configurations de terminal (`alacritty.toml`, `foot.ini`, `kitty.conf`) d'un thème
> installé depuis un dépôt git : les couleurs viennent alors de `colors.toml` et la transparence reste
> celle par défaut (0.65). Pour garder la transparence à 0.33, copie ces trois fichiers à la main dans
> `~/.config/omarchy/themes/monokai-rain/`.

## Extras (facultatifs)

Tout ce qui dépasse le thème Omarchy lui-même est dans `extras/` :

    git clone https://github.com/jhouedanou/omarchy-monokai-rain-theme
    cd omarchy-monokai-rain-theme/extras
    ./install-extras.sh            # ou : ./install-extras.sh --no-firefox

Le script n'utilise pas sudo et sauvegarde les fichiers qu'il remplace (`*.bak.<date>`). Il installe :

- **GTK3** (`gtk-3.0/`) : thème `Monokai-Pro` basé sur Adwaita sombre, pour FileZilla, LibreOffice, etc.
  Les applications Qt le suivent aussi quand `QT_QPA_PLATFORMTHEME=gtk3`.
- **GTK4 / libadwaita** (`gtk-4.0/monokai-pro.css`) : mêmes couleurs pour Nautilus, Evince…
- **Hook Omarchy** (`hooks/gtk-monokai-pro.sh`) : applique le thème GTK à chaque changement de thème,
  uniquement quand le thème actif est `monokai-rain` (ou `monokai-pro`). Avec un autre thème, Omarchy
  remet Adwaita.
- **FileZilla** (`applications/filezilla.desktop`) : lanceur qui force le thème GTK, quel que soit le thème Omarchy.
- **Firefox** (`firefox/`) : `userChrome.css` (onglets, barre d'adresse, menus) et `userContent.css`
  (pages internes), activés par la préférence `toolkit.legacyUserProfileCustomizations.stylesheets`.
  Les sites web ne sont pas modifiés.

### Écran de démarrage Plymouth

`extras/plymouth/` contient le thème Plymouth « pluie Matrix » sur fond noir, recoloré avec la palette
du thème Omarchy actif (demande sudo et reconstruit l'image de démarrage) :

    cd extras/plymouth
    ./build.sh && ./install.sh

Version autonome et documentation : https://github.com/jhouedanou/omarchy-matrix-plymouth

### Régénérer le papier peint

Après `./build.sh` (qui génère les bandes `strip-*.png`) :

    extras/scripts/monokai-rain-wallpaper sortie.png [graine]

Une autre graine donne une autre répartition des colonnes. Nécessite ImageMagick.

## Licence

MIT. La palette s'inspire de [Monokai Pro](https://monokai.pro/) ; ce thème n'est pas affilié à Monokai.
L'écran de mot de passe Plymouth est adapté du thème Plymouth d'Omarchy (MIT).
