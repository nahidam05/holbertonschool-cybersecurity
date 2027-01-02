#!/bin/bash
grep "$2" "$1" | sed -nE 's|.*cmd=([A-Za-z0-9+/=]+).*|\1|p' | head -n 1 | base64 -d > "$3"
