#!/bin/bash
chown root:$2 "$1" && chmod 2750 "$1" && printf "%s/*.log {\n    create 0640 root %s\n    missingok\n    notifempty\n    compress\n    delaycompress\n    copytruncate\n}\n" "$1" "$2" | sudo tee /etc/logrotate.d/app > /dev/null
