# List available recipes
default:
    @just --list

# Preview against demo-api from source on localhost:8080
preview-local port="8765":
    #!/usr/bin/env bash
    set -euo pipefail
    url="http://localhost:{{port}}/index.html?api=http://localhost:8080/"
    echo "Serving demo-spa -> $url"
    echo "Ctrl-C to stop."
    trap 'kill 0' EXIT
    python3 -m http.server {{port}} --directory . >/dev/null 2>&1 &
    sleep 1
    open "$url" 2>/dev/null || echo "Open: $url"
    wait

# Preview against a live sandbox's API, such as just preview guest-foo
preview workspace port="8765":
    #!/usr/bin/env bash
    set -euo pipefail
    name="{{workspace}}"
    api="${name#guest-}-api.mattjarrett.dev"
    url="http://localhost:{{port}}/index.html?api=https://$api/"
    if lsof -nP -iTCP:{{port}} -sTCP:LISTEN >/dev/null 2>&1; then
        echo "Reusing the server already on :{{port}}"
        open "$url" 2>/dev/null || echo "Open: $url"
        exit 0
    fi
    echo "Serving demo-spa -> $url"
    echo "Ctrl-C to stop."
    trap 'kill 0' EXIT
    python3 -m http.server {{port}} --directory . >/dev/null 2>&1 &
    sleep 1
    open "$url" 2>/dev/null || echo "Open: $url"
    wait
