#!/bin/bash
t=$(mktemp)
echo "$1 ALL=(ALL) /usr/bin/systemctl restart apache2, /usr/bin/journalctl" > "$t"
visudo -c -f "$t" >/dev/null && cp "$t" /etc/sudoers.d/junior && chmod 440 /etc/sudoers.d/junior
rm -f "$t"
