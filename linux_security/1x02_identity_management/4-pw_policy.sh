#!/bin/bash
dpkg -s "$1" >/dev/null 2>&1 || apt-get install -y "$1" >/dev/null
sed -i -E '/pam_pwquality\.so/s/pam_pwquality\.so.*/pam_pwquality.so retry=3 minlen=12 minclass=3/' "$2"
grep -q 'pam_pwquality\.so' "$2" || sed -i '0,/^password.*pam_unix\.so/s//password requisite pam_pwquality.so retry=3 minlen=12 minclass=3\n&/' "$2"
