#!/usr/bin/env bash
# Copies Home Inicio SVG exports (and header avatar PNG) into this app's asset catalog.
# Run from the Git repo root (euroshop-ios):  bash scripts/mk_home_inicio_assets.sh
# Design exports live under the parent workspace: ../../mesa_trabajo/pantalla_inicio/assets

set -euo pipefail

IOS_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="${IOS_ROOT}/../../mesa_trabajo/pantalla_inicio/assets"
ROOT="${IOS_ROOT}/Euroshop/Resources/Assets.xcassets"

if [[ ! -d "$SRC" ]]; then
  echo "Missing design assets folder: $SRC" >&2
  echo "(Expected: proyecto_euroshop/mesa_trabajo/pantalla_inicio/assets next to sube_desde_mac/)" >&2
  exit 1
fi
if [[ ! -d "$ROOT" ]]; then
  echo "Missing Xcode asset catalog: $ROOT" >&2
  exit 1
fi

write_contents() {
  local d="$1"
  cat > "${d}/Contents.json" << 'JSONEOF'
{
  "images" : [
    {
      "filename" : "icon.svg",
      "idiom" : "universal"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  },
  "properties" : {
    "preserves-vector-representation" : true
  }
}
JSONEOF
}

mkimg() {
  local name="$1"
  local srcfile="$2"
  local dest="${ROOT}/${name}.imageset"
  mkdir -p "$dest"
  cp "${SRC}/${srcfile}" "${dest}/icon.svg"
  write_contents "$dest"
  echo "OK ${name} <- ${srcfile}"
}

mkimg "HomeInicioIconMenu"          "icon-circle.svg"
mkimg "HomeInicioIconNotification" "Huge-icon_device_outline_notification_01.svg"
mkimg "HomeInicioIconExchange"      "Huge-icon_arrows_outline_exchange.svg"
mkimg "HomeInicioIconGPS"           "Huge-icon_navigation_maps_outline_gps.svg"
mkimg "HomeInicioIconPlanchado"     "Huge-icon_weather_outline_last-quarter-moon.svg"
mkimg "HomeInicioIconEurosis"       "Huge-icon_grid_solid_grid_01.svg"
mkimg "HomeInicioIconMantener"      "Huge-icon_device_solid_screenshot.svg"
mkimg "HomeInicioIconWorkshopArrow" "arrow-long-right.svg"
mkimg "HomeInicioTabHome"           "home-line.svg"
mkimg "HomeInicioTabCalendar"       "Huge-icon_education_outline_calendar.svg"
mkimg "HomeInicioTabStore"          "Huge-icon_ecommerce_outline_store.svg"
mkimg "HomeInicioTabHelp"           "huge-icon_education_outline_help_02.svg"

AVATAR_DEST="${ROOT}/HomeInicioHeaderAvatar.imageset"
mkdir -p "$AVATAR_DEST"
cp "${SRC}/Ellipse_7.png" "${AVATAR_DEST}/avatar.png"
cat > "${AVATAR_DEST}/Contents.json" << 'AVATAREOF'
{
  "images" : [
    {
      "filename" : "avatar.png",
      "idiom" : "universal",
      "scale" : "1x"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
AVATAREOF
echo "OK HomeInicioHeaderAvatar <- Ellipse_7.png"

echo "Done. Listing:"
ls -la "${ROOT}"/HomeInicio*.imageset
