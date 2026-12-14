#!/usr/bin/env bash
# Smoke test of the running site on an empty database: it answers, serves the pages and keeps the account closed.
# Usage: tests/e2e.sh http://127.0.0.1:8099   (run by scripts/check.sh)
B="${1:-http://127.0.0.1:8008}"
pass=0; fail=0
ok(){ if [ "$2" = "$3" ]; then pass=$((pass+1)); else fail=$((fail+1)); echo "FAIL: $1 (got $2, want $3)"; fi; }
code(){ curl -s -o /dev/null -w '%{http_code}' --max-time 20 "$@"; }

# Static files are served by the web server, not by index.php: here they must exist, the deploy asks the live site.
for file in sw.js manifest.webmanifest assets/app.css assets/app.js vendor/mindar.js demo-target.png; do
    ok "public/$file" "$([ -s "public/$file" ] && echo built || echo missing)" built
done
# A folder in public/ with the name of a route hides the page on the web server (403).
for route in demo login targets s auth api; do
    ok "no folder public/$route" "$([ -d "public/$route" ] && echo folder || echo none)" none
done
for path in / /demo /login /api/health; do
    ok "GET $path" "$(code "$B$path")" 200
done
ok "home loads the app bundle" "$(curl -s "$B/" | grep -c 'assets/app\.js' | sed 's/^[1-9].*/yes/')" yes
ok "database ok" "$(curl -s "$B/api/health" | grep -o '"database":"ok"')" '"database":"ok"'
ok "unknown page" "$(code "$B/nope")" 404
ok "unknown target" "$(code "$B/s/nope")" 404
ok "account needs sign-in" "$(code -L --max-redirs 0 "$B/targets" | sed 's/^30[23]$/closed/; s/^401$/closed/')" closed
echo "passed=$pass failed=$fail"; [ "$fail" = 0 ]
