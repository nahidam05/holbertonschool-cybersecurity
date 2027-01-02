#!/bin/bash
grep "Failed password" "$1" | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | sed -E 's/^ +//'
