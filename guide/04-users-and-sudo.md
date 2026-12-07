# 04 — Users and sudo

Status: next step, not yet executed or verified in the recorded session.

## Install sudo and create groups

Run as root in the VM (`su -` if necessary).

```bash
apt install sudo
sudo --version
getent group user42 || groupadd user42
usermod -aG sudo,user42 slaarous
id slaarous
getent group sudo
getent group user42
```

## Test user privileges

1. Exit the root shell.
2. Log out of the normal user session.
3. Log in again as `slaarous`.

```bash
id
sudo whoami
```

Expected: `sudo` and `user42` appear in the group list; `sudo whoami` returns `root` after entering the normal user's password.

## Pending sudo policy

- [ ] Create `/var/log/sudo/` with appropriate restrictive permissions.
- [ ] Use `visudo` to edit sudo policy safely.
- [ ] Limit password attempts to 3.
- [ ] Set a custom incorrect-password message.
- [ ] Enable input and output logging under `/var/log/sudo/`.
- [ ] Enable TTY enforcement.
- [ ] Set a restricted `secure_path`.
- [ ] Validate the syntax with `visudo -c`.
- [ ] Test authorization, failed attempts, and logs.

Do not mark these steps completed until tested. Keep an independent root session available when modifying sudo policy.

Next: [Remaining configuration](05-remaining-configuration.md).
