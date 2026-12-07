# 02 — Debian installation and encrypted LVM

Status: completed. Menu wording may vary by installer version.

## Initial configuration

| Screen | Selection |
| --- | --- |
| Language | English |
| Location | Other → Africa → Morocco |
| Locale | United States (`en_US.UTF-8`) |
| Keyboard | Select the matching physical keyboard layout |
| Hostname | `slaarous42` |
| Domain name | Blank |
| Root password | Set a strong, unique password |
| Full name / username | `slaarous` |
| User password | Set a different strong password |

Do not record passwords or the encryption passphrase in the repository.

## Manual partitioning

1. Partition disks → Manual.
2. Select the new `ATA VBOX HARDDISK` (`/dev/sda`, approximately 34.4 GB).
3. Confirm creation of an empty partition table on that virtual disk only.
4. Select FREE SPACE → Create a new partition.

### Boot partition

| Setting | Value |
| --- | --- |
| Size | `524 MB` (actual: about 499 MiB) |
| Type | Primary |
| Location | Beginning |
| Use as | Ext4 journaling file system |
| Mount point | `/boot` |
| Mount options | defaults |
| Bootable flag | on |

Select Done setting up the partition.

### Encrypted partition

1. Select remaining FREE SPACE → Create a new partition.
2. Size: `max`; type: Logical; location: Beginning if requested.
3. Apply these settings to partition #5 (`sda5`).

| Setting | Value |
| --- | --- |
| Use as | physical volume for encryption |
| Encryption method | Device-mapper (dm-crypt) |
| Encryption | AES |
| Key size | 256 |
| IV algorithm | xts-plain64 |
| Encryption key | Passphrase |
| Erase data | No for a new empty VDI with limited host storage; see note below |
| Bootable flag | off |

4. Done setting up the partition → Configure encrypted volumes.
5. Confirm writing the virtual disk partition changes when prompted.
6. Create encrypted volumes → select `/dev/sda5` only using Space → Continue.
7. Finish the encryption configuration; set and confirm a strong, unique LUKS passphrase when prompted.

Actual installation note: `Erase data` was initially enabled. VirtualBox ran out of host disk space. After freeing host space, the VM was resumed and only the random-data overwrite was cancelled. LUKS creation succeeded. Skipping the overwrite reduces protection against some storage metadata leakage; it does not disable LUKS. For a disk with pre-existing sensitive data, do not assume skipping the overwrite securely erases it.

### Create LVM physical volume and volume group

1. Select the partition entry under Encrypted volume (`sda5_crypt`), not raw `sda5`.
2. Use as → physical volume for LVM.
3. Done setting up the partition → Configure the Logical Volume Manager.
4. Confirm changes if prompted.
5. Create volume group → name: `LVMGroup`.
6. Select `/dev/mapper/sda5_crypt` only → Continue.

### Create seven logical volumes

Repeat Create logical volume → `LVMGroup` → name → size for each row.

| LV name | Size to enter | Use as (next step) | Mount point |
| --- | --- | --- | --- |
| `root` | `10GiB` | ext4 | `/` |
| `swap` | `2356MiB` | swap area | None |
| `home` | `5GiB` | ext4 | `/home` |
| `var` | `3GiB` | ext4 | `/var` |
| `srv` | `3GiB` | ext4 | `/srv` |
| `tmp` | `3GiB` | ext4 | `/tmp` |
| `var-log` | `4GiB` | ext4 | `/var/log` |

1. Display configuration details → verify all seven names and sizes.
2. Continue → Finish (LVM menu).
3. Select the `#1` entry below each LV and set its filesystem and mount point using the table.
4. For `/var/log`, select Enter manually and enter `/var/log`.
5. For swap, choose swap area; do not assign a mount point.
6. Done setting up the partition after each LV.
7. Verify `/boot`, encrypted `sda5_crypt`, and all seven LVs.
8. Finish partitioning and write changes to disk → verify target devices → Yes.

## Package manager and software

| Screen | Selection |
| --- | --- |
| Scan extra installation media | No |
| Use a network mirror (if prompted) | Yes |
| Debian mirror | `deb.debian.org` if available |
| HTTP proxy (if none required) | Blank |
| Package usage survey | No |
| Software selection | Only `standard system utilities` checked |

Verify that Debian desktop environment, GNOME, all other desktops, web server and SSH server are unchecked. Install the required services separately later.

## GRUB and first reboot

1. Install GRUB boot loader to primary drive → Yes.
2. Select `/dev/sda` (whole virtual disk, not `/dev/sda1` or `/dev/sda5`).
3. On Installation complete, remove the ISO if it remains attached: Devices → Optical Drives → Remove disk from virtual drive.
4. Continue to reboot.
5. Enter the LUKS passphrase at the unlock prompt.
6. Log in as `slaarous` with the user password.

Next: [Verification](03-verification.md).
