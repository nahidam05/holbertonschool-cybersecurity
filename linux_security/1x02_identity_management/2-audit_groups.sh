#!/bin/bash
for u in $(awk -F: '$3>=1000 {print $1}' "$1"); do id -nG "$u" | tr ' ' '\n' | grep -xE 'disk|docker|shadow' | sed "s/^/$u:/"; done
