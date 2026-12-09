#!/bin/bash
# SPDX-FileCopyrightText: 2026 Olav Seyfarth, Contributors <https://github.com/datenschutz-individuell/hinschg-meldekanal/blob/main/CONTRIBUTORS.md>
# SPDX-License-Identifier: LicenseRef-hinschg-meldekanal
# Tests for the Cache-Control of common/style.php: cached only for the exact version (file and hue).
set -u
cd "$(dirname "$0")/.." || exit 2
# One level deeper: the operator settings.json is read from $T (fresh, none), not from a stray one next to the temp folder
R=$PWD; T=$(mktemp -d); K=$T/kunde/portal; P=18723; B=http://127.0.0.1:$P
mkdir -p "$K"; ln -s "$R/portal/common" "$K/common"; ln -s "$R/portal/index.php" "$K/index.php"
echo '{"Farbton":"174"}' > "$K/settings.json"
curl -s -o /dev/null $B/ && { echo "FEHLER: Port $P belegt"; exit 1; }
php -S 127.0.0.1:$P -t "$K" >/dev/null 2>&1 & S=$!
trap 'kill $S 2>/dev/null; rm -rf "$T"' EXIT
for _ in $(seq 50); do curl -s -o /dev/null $B/ && break; sleep 0.1; done
kill -0 $S 2>/dev/null || { echo "FEHLER: php -S auf Port $P nicht gestartet (belegt?)"; exit 1; }
ok=0; fehler=0
pruef() { if eval "$2"; then ok=$((ok+1)); else echo "FEHLER: $1"; fehler=$((fehler+1)); fi; }
cc() { curl -s -D - -o /dev/null "$B/common/style.php$1" | grep -i '^cache-control:' | tr -d '\r' | cut -d' ' -f2-; }

v=$(curl -s $B/ | grep -o 'style.php?v=[^"]*' | cut -d= -f2)
pruef "Seite verlinkt Version aus Änderungszeit und Farbton" '[ "$v" = "$(stat -c %Y portal/common/style.php)-174" ]'
pruef "passende Version: ein Tag" '[ "$(cc "?v=$v")" = "public, max-age=86400" ]'
pruef "anderer Farbton in v: no-cache" '[ "$(cc "?v=${v%-*}-30")" = "no-cache" ]'
pruef "ohne v: no-cache" '[ "$(cc "")" = "no-cache" ]'
echo '{"Farbton":[1]}' > "$K/settings.json"
pruef "Farbton als Array: Seite läuft, Version mit 220" '[ "$(curl -s -o /dev/null -w "%{http_code}" $B/)" = 200 ] && curl -s $B/ | grep -q "style.php?v=[0-9]*-220\""'

echo '{"Farbton":"30"}' > "$T/settings.json"; echo '{}' > "$K/settings.json"
pruef "Farbton der Betreiber-Einstellungen gilt nicht" 'curl -s $B/ | grep -q "style.php?v=[0-9]*-220\""'

echo "$ok ok, $fehler Fehler"
[ "$fehler" -eq 0 ]
