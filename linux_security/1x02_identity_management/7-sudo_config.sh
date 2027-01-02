#!/bin/bash
t=$(mktemp)
echo "$1 ALL=(ALL) /usr/bin/systemctl restart apache2, /usr/bin/journalctl" > "$t"
visudo -cf "$t" >/dev/null && install -m 440 -o root -g root "$t" /etc/sudoers.d/junior
rm -f "$t"
