*This project has been created as part of the 42 curriculum by slaarous.*

# Born2beRoot

## Description

Born2beRoot is a system administration project at 42. Its purpose is to build and secure a minimal Linux server inside a virtual machine, understand the underlying operating system, and demonstrate the configuration during a peer evaluation.

This project uses Debian GNU/Linux 13 (Trixie), installed from an amd64 netinst ISO in Oracle VirtualBox. The virtual machine is configured without a desktop environment. Its storage uses LUKS encryption and LVM, with seven logical volumes matching the intended bonus partition layout.

**Current status:** Debian installation, encrypted partitioning, first boot, network connectivity and APT repository access have been verified. User-group setup, security policies, monitoring and bonus services are not yet verified or completed.

### Environment

| Component | Configuration |
| --- | --- |
| Host OS | Debian GNU/Linux |
| Guest OS | Debian 13 Trixie (amd64) |
| Installation media | Debian 13.8 netinst ISO |
| Hypervisor | Oracle VirtualBox |
| Virtual hardware | 2 vCPUs, 2 GiB RAM, 32 GiB dynamic VDI |
| Firmware | Legacy BIOS (EFI disabled) |
| Network | NAT |
| Hostname | `slaarous42` |
| User | `slaarous` |
| Storage | MBR, LUKS, LVM, ext4 and swap |

### Operating system choice: Debian vs Rocky Linux

| Debian | Rocky Linux |
| --- | --- |
| Stable distribution with extensive documentation and a large package repository. | Enterprise-oriented distribution compatible with the RHEL ecosystem. |
| Uses APT/dpkg; AppArmor is available for mandatory access control. | Uses DNF/RPM; SELinux is the standard mandatory access control system. |
| Familiar tooling and a minimal installation make it approachable for this project. | Enterprise-style conventions and SELinux policies provide valuable administration experience. |
| Stable packages may be older than upstream releases. | Some applications may need additional repositories; SELinux policy management can have a steeper learning curve for beginners. |

Debian was selected because it is already familiar to the project author and provides a straightforward minimal installation and package management workflow.

### Main design choices

- **Partitioning:** a separate unencrypted `/boot`, with seven logical volumes inside an encrypted LUKS container. Separate filesystems isolate storage usage; a small unallocated LVM reserve allows future expansion.
- **Security (planned):** enforce password aging and quality rules, restrict sudo attempts and paths, log sudo input/output, enable AppArmor and configure UFW.
- **User management (partially complete):** a root account and the normal account `slaarous` exist; membership in `sudo` and `user42` is the next step.
- **Services (planned):** OpenSSH on TCP 4242, cron-based Bash monitoring, and for the bonus, WordPress with Lighttpd, MariaDB and PHP, plus one additional permitted service.

### AppArmor vs SELinux

AppArmor uses profiles that primarily identify resources by paths. SELinux uses security labels, types and policies to control access. Both implement mandatory access control in addition to ordinary Unix permissions. AppArmor is selected for the Debian guest, as required by the subject.

### UFW vs firewalld

UFW provides a simple command-line interface for managing firewall rules. firewalld uses zones and services, supports runtime and permanent configuration, and is commonly used in the Rocky Linux ecosystem. UFW is the planned firewall for this Debian installation.

### VirtualBox vs UTM

VirtualBox provides a hosted hypervisor and virtual hardware on supported platforms, with VDI disk images and NAT networking. UTM provides virtualization and emulation using QEMU and, on supported Apple systems, Apple virtualization capabilities. The project uses VirtualBox because it runs on the current Debian host. UTM is the alternative allowed by the subject when VirtualBox cannot be used.

## Instructions

No application compilation is required. Set up a VirtualBox virtual machine, install Debian, and follow the configuration guides below. Run the virtual machine from VirtualBox, unlock the encrypted volume at boot, and log in with the configured user account.

| Guide | Status |
| --- | --- |
| [01 — Virtual machine setup](guide/01-virtual-machine.md) | Completed |
| [02 — Debian installation and encrypted LVM](guide/02-debian-installation.md) | Completed |
| [03 — First boot and verification](guide/03-verification.md) | Completed |
| [04 — Users and sudo](guide/04-users-and-sudo.md) | Next step; not yet verified |
| [05 — Remaining configuration checklist](guide/05-remaining-configuration.md) | Pending |
| [06 — Final verification and submission](guide/06-submission.md) | Pending |

After installation, use these commands in the guest to inspect the current system:

```bash
whoami
hostname
lsblk
df -h
free -h
```

### Partition layout

```text
sda                         32G    disk
├─sda1                      499M   part  /boot
├─sda2                      1K     part
└─sda5                      31.5G  part
  └─sda5_crypt              31.5G  crypt
    ├─LVMGroup-root         10G    lvm   /
    ├─LVMGroup-swap         2.3G   lvm   [SWAP]
    ├─LVMGroup-home         5G     lvm   /home
    ├─LVMGroup-var          3G     lvm   /var
    ├─LVMGroup-srv          3G     lvm   /srv
    ├─LVMGroup-tmp          3G     lvm   /tmp
    └─LVMGroup-var--log      4G     lvm   /var/log
```

### Submission

This repository is a personal working guide, not the final evaluation repository. According to subject version 5.2, the final submission contains `README.md` and `signature.txt` at its root. Do not submit the virtual disk, ISO, passwords, private keys or personal guide directory. Generate the actual disk signature only after the final configuration and tests; it has not yet been generated.

## Resources

- Born2beRoot subject, version 5.2 (42 Intra).
- [Debian installation guide](https://www.debian.org/releases/stable/installmanual)
- [Debian Reference](https://www.debian.org/doc/manuals/debian-reference/)
- [VirtualBox documentation](https://www.virtualbox.org/manual/)
- [Debian Administrator's Handbook](https://www.debian.org/doc/manuals/debian-handbook/)
- [cryptsetup documentation](https://gitlab.com/cryptsetup/cryptsetup/-/wikis/home)
- [AppArmor documentation](https://gitlab.com/apparmor/apparmor/-/wikis/Documentation)
- Local manual pages: `man apt`, `man lsblk`, `man lvm`, `man cryptsetup`, `man sudo`, `man sudoers`, `man usermod`, `man sshd_config`, `man ufw`, `man crontab`.

### AI usage

NOT use ,
