# Identity & Access Management

Bash scripts for auditing and hardening Linux accounts.

- `0-audit_uid.sh`: lists accounts with UID 0 other than root.
- `1-audit_shells.sh`: lists service accounts with an interactive shell.
- `2-audit_groups.sh`: lists standard users in dangerous groups.
- `3-harden_ssh.sh`: hardens the SSH server configuration.
- `4-pw_policy.sh`: enforces password complexity through PAM.
- `5-audit_crypto.sh`: lists accounts with MD5 password hashes.
- `6-onboard.sh`: creates a key-only user account.
- `7-sudo_config.sh`: grants limited sudo rights to a junior user.
