# 01 — Virtual machine setup

Status: completed.

## On the host

```bash
uname -m
df -h "$HOME"
```

1. Download the Debian stable amd64 netinst ISO from https://www.debian.org/distrib/ (amd64 for an x86-64 host).
2. Open VirtualBox → New.
3. Apply the following settings.

| Setting | Value |
| --- | --- |
| Name | `Boorn2beroot` (actual VM name; a different name is fine) |
| ISO | `debian-13.8.0-amd64-netinst.iso` |
| OS | Linux / Debian 13 Trixie (64-bit) |
| Proceed with Unattended Installation | Unchecked |
| Base Memory | 2048 MB |
| CPUs | 2 |
| Use EFI | Unchecked |
| Virtual hard disk | Create new |
| Disk size | 32 GiB |
| Disk format | VDI |
| Pre-allocate Full Size | Unchecked |
| Network Adapter 1 | NAT |

4. Finish → Start → Install.

Do not attach an existing disk containing important data. Check host free space before installation; the dynamically allocated VDI can grow to its configured capacity.

Next: [Debian installation](02-debian-installation.md).
