#!/bin/bash
ls -lA "$1" | tail -n +2 | awk '{print $3}' | sort | uniq -c | sort -rn | head -n 1 | awk '{print $1, $2}'
