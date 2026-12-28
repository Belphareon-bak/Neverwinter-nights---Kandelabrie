set -euo pipefail
p="$1"
zip="$p/Kandelabrie-r22-na-r23.2.zip"
base="$2"
out="$3"
reject() {
 if python3 "$zip" "${@:2}" > zprava 2>&1; then exit 1;fi
 grep -F "$1" zprava
}
mkdir jine
ln -s "$base" jine/skryty.mod
echo abc >'Kandelabrie - Finalni sestava.mod'
ln -s "$out" jina.mod
reject "nebyl nalezen"
test ! -e r23.2
cp "$base" Kandelabrie281226.mod
cp Kandelabrie281226.mod 'Záloha 28.MOD'
reject "Více shod"
test ! -e r23.2
reject "nemá SHA-256" jina.mod
python3 "$zip" 'Záloha 28.MOD'
cmp "$out" 'r23.2/Záloha 28.MOD'
mv 'Záloha 28.MOD' jine/
python3 "$zip"
cmp "$out" r23.2/Kandelabrie281226.mod
reject "Výstup už existuje"
python3 "$zip" Kandelabrie281226.mod "vlastní výstup.mod"
cmp "$out" "vlastní výstup.mod"
cmp "$base" Kandelabrie281226.mod
echo PASS
