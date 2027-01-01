#!/bin/bash
f=/usr/local/bin/audit-read-secret; s=/etc/sudoers.d/audit-read-secret; printf '#!/bin/sh\nexec /bin/cat /var/www/html/secret_config.php\n' > "$f" && chown root:root "$f" && chmod 755 "$f" && echo "$1 ALL=(root) NOPASSWD: $f \"\"" > "$s" && chmod 440 "$s"
