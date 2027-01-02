#!/bin/bash
sed -i -E '/^[#[:space:]]*(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)[[:space:]=]/Id' "$1"
sed -i '1i PermitRootLogin no\nPasswordAuthentication no\nPubkeyAuthentication yes' "$1"
sshd -t -f "$1" && systemctl reload ssh
