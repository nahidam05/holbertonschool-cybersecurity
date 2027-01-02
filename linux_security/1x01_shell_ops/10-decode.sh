#!/bin/bash
grep "$2" "$1" | grep -oE 'cmd=[A-Za-z0-9+/=]+' | head -n 1 | cut -d= -f2- | base64 -d > "$3"
