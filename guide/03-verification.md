# 03 — First boot and verification

Status: completed for the checks below. Run the commands in the guest unless marked HOST.

## Normal user

```bash
whoami
hostname
lsblk
df -h
free -h
hostnamectl
ip a
```

Expected / observed:

- [x] Username: `slaarous`
- [x] Hostname: `slaarous42`
- [x] Debian 13 Trixie, x86-64, VirtualBox
- [x] `sda5_crypt` contains all seven LVs
- [x] `/`, `/boot`, `/home`, `/var`, `/srv`, `/tmp`, `/var/log` mounted
- [x] Swap active (2.3 GiB)
- [x] RAM approximately 1.9 GiB visible
- [x] IPv4 assigned (observed `10.0.2.15/24` on `enp0s3`)

`hostnamectl` may report access denied for hardware UUID/serial when run as an unprivileged user.

## Root session

```bash
su -
whoami
dpkg -l | grep -E 'xserver-xorg|xwayland|task-.*desktop'
ping -c 4 deb.debian.org
apt update
```

- [x] `whoami` returns `root`.
- [x] Graphical-package check returned no matches (initial check; not exhaustive).
- [x] DNS and ping succeeded; 0% packet loss.
- [x] APT update succeeded; all packages were up to date at the time of the test.

## Host storage check (HOST, outside the VM)

```bash
df -h "$HOME"
du -sh "$HOME/VirtualBox VMs/Boorn2beroot"
```

Recheck before installing more packages. Host disk usage was previously a blocker; the last reported recovery showed 16 GiB available before installation continued.

Next: [Users and sudo](04-users-and-sudo.md).
