#!/bin/sh
# Project build script. CI runs this to produce the artifact under out/.
set -e
mkdir -p out
echo "<html><body>docs site v1</body></html>" > out/index.html
echo "[build] wrote out/index.html"
