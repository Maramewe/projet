#!/usr/bin/env bash
# Régénère toutes les images du profil (assets/) à partir des pages HTML de ce dossier.
# Chaque image existe en deux versions : nom.png (thème sombre) et nom-clair.png (thème clair).
# Usage : ./source/generer.sh   (depuis n'importe où)
set -euo pipefail
ICI="$(cd "$(dirname "$0")" && pwd)"
SORTIE="$ICI/.."
mkdir -p "$SORTIE"

photo() {  # photo <url> <largeur> <hauteur> <fichier.png>
  # Chromium headless rogne les bords de la fenêtre : on capture plus grand, puis on recadre à la taille exacte.
  chromium --headless --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --force-device-scale-factor=2 --default-background-color=00000000 --virtual-time-budget=6000 \
    --window-size="$(($2 + 300)),$(($3 + 300))" --screenshot="$SORTIE/$4" "file://$ICI/$1" 2>/dev/null
  magick "$SORTIE/$4" -crop "$(($2 * 2))x$(($3 * 2))+0+0" +repage "PNG32:$SORTIE/$4"
}

capturer() {  # capturer <page.html[?c=composant]> <largeur> <hauteur> <nom>  →  nom.png et nom-clair.png
  local separateur="?"
  [[ "$1" == *"?"* ]] && separateur="&"
  photo "$1" "$2" "$3" "$4.png"
  photo "$1${separateur}theme=clair" "$2" "$3" "$4-clair.png"
  echo "  $4"
}

couper_formation() {  # Carte coupée en deux : seule la partie droite (le bouton LinkedIn) sera un lien dans le README.
  local f="$1" suffixe
  for suffixe in "" "-clair"; do
    magick "$SORTIE/formation-$f$suffixe.png" -crop 2160x256+0+0 +repage "PNG32:$SORTIE/formation-$f-carte$suffixe.png"
    magick "$SORTIE/formation-$f$suffixe.png" -crop 400x256+2160+0 +repage "PNG32:$SORTIE/formation-$f-bouton$suffixe.png"
    rm "$SORTIE/formation-$f$suffixe.png"
  done
}

capturer banniere.html 1280 340 banniere
capturer domaines.html 1280 520 domaines
capturer "composants.html?c=bouton-linkedin" 420 72 bouton-linkedin
capturer "composants.html?c=apropos" 1280 330 apropos
capturer "composants.html?c=titre-formation" 1280 120 titre-formation
for f in igensia jedha-fullstack jedha-essentials; do
  capturer "composants.html?c=formation-$f" 1280 128 "formation-$f"
  couper_formation "$f"
done
capturer "composants.html?c=pratique" 1280 470 pratique
capturer "composants.html?c=titre-projets" 1280 120 titre-projets
capturer "composants.html?c=titre-outils" 1280 120 titre-outils
for o in windows-server active-directory debian opnsense wireshark packet-tracer gns3 \
         vmware bash python git github root-me tryhackme; do
  capturer "composants.html?c=outil-$o" 300 84 "outil-$o"
done
capturer "composants.html?c=moment" 1280 230 moment
capturer "composants.html?c=contact" 1280 220 pied
# Carte de contact (« pied ») découpée en tranches verticales : texte (0–700 px), un bouton tous les 108 px, puis la fin de la carte.
for suffixe in "" "-clair"; do
  source_png="$SORTIE/pied$suffixe.png"
  magick "$source_png" -crop 1400x440+0+0 +repage "PNG32:$SORTIE/pied-texte$suffixe.png"
  i=0
  for r in linkedin mail root-me tryhackme portfolio; do
    magick "$source_png" -crop "216x440+$((1400 + i * 216))+0" +repage "PNG32:$SORTIE/pied-$r$suffixe.png"
    i=$((i + 1))
  done
  magick "$source_png" -crop 80x440+2480+0 +repage "PNG32:$SORTIE/pied-fin$suffixe.png"
  rm "$source_png"
done
