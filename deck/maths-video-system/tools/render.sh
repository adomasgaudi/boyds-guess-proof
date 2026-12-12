#!/bin/sh
# Render every component preview in both themes with headless Chrome (audio muted) and tile them into sheets.
cd "$(dirname "$0")/.." || exit 1
rm -rf check; python -I tools/harness.py . check board >/dev/null; python -I tools/harness.py . check paper >/dev/null
cd check; C="/c/Program Files/Google/Chrome/Application/chrome.exe"; W=$(cygpath -m "$PWD"); U="file:///$(echo "$W" | sed 's/ /%20/g')"
for f in *.html; do b=${f%.html}
  "$C" --headless=new --disable-gpu --mute-audio --hide-scrollbars --window-size=960,540 --virtual-time-budget=25000 "--screenshot=$W/$b.png" "$U/$f" >/dev/null 2>&1
  t=$("$C" --headless=new --disable-gpu --mute-audio --virtual-time-budget=25000 --dump-dom "$U/$f" 2>/dev/null | grep -o '<title>ERR[^<]*'); echo "$b|${t:-ok}" >> errors.txt
done
for th in board paper; do i=0; for f in $(ls *-$th.png); do cp "$f" seq_$(printf %02d $i).png; i=$((i+1)); done
  ffmpeg -loglevel error -y -i seq_%02d.png -vf "scale=480:-1,tile=4x4" -frames:v 1 sheet-$th.png; rm seq_*; done
ls *.png | wc -l; grep -v '|ok' errors.txt || echo "no script errors"
