#!/bin/bash
cd "$(dirname "$0")"
open -a "Google Chrome" "http://localhost:8766/index.html" 2>/dev/null || open "http://localhost:8766/index.html"
python3 -m http.server 8766
