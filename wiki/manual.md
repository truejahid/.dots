# Arch Linux Manual Installation Guide (Btrfs, Snapper & Hibernation)

A clean, single-pass Arch Linux installation designed for UEFI systems with Btrfs subvolumes, bootable writable snapshots, and zero-config UEFI hibernation.

- **Boot & Snapshots:** 1 GB FAT32 EFI partition mounted at `/efi` so `/boot` stays inside Btrfs `@` and every snapshot captures matching kernels and initramfs.
- **Hibernation:** Dedicated swap partition (`RAM + 2G`) paired with `systemd` initramfs and the `resume` hook—no manual `resume=UUID` kernel parameter required.
- **Editor & Shell:** `vim` (substitute `nvim` anywhere) and `zsh` as the default user shell.

---

## Partition & Subvolume Layout

| Partition | Size | Filesystem | Mount Point | Purpose |
| :--- | :--- | :--- | :--- | :--- |
| `/dev/nvme0n1p1` | `1G` | FAT32 (`EFI System`) | `/efi` | UEFI bootloader (`GRUB`) |
| `/dev/nvme0n1p2` | `RAM + 2G` | `linux-swap` | `[SWAP]` | Swap & hibernation |
| `/dev/nvme0n1p3` | Remaining | Btrfs (`Linux filesystem`) | `/` (subvolumes) | `@`, `@home`, `@log`, `@pkg`, `@snapshots` |

*(Replace `/dev/nvme0n1` with `/dev/sda` if using a SATA drive.)*

---

## 1. Network & Clock

```bash
iwctl
# Inside [iwd]# prompt:
device list
station wlan0 scan
station wlan0 get-networks
station wlan0 connect "<YOUR_WIFI_NAME>"
exit

ping -c 3 archlinux.org
timedatectl set-ntp true
```

---

## 2. Partition & Format

```bash
lsblk
cfdisk /dev/nvme0n1
```

Create a **`gpt`** label with:
1. `1G` -> **`EFI System`**
2. `RAM + 2G` (e.g., `10G` for 8 GB RAM) -> **`Linux swap`**
3. Remaining space -> **`Linux filesystem`**
4. Select **`Write`** -> `yes` -> **`Quit`**.

Format the partitions:
```bash
mkfs.fat -F 32 /dev/nvme0n1p1
mkswap -f /dev/nvme0n1p2
mkfs.btrfs -f /dev/nvme0n1p3
```

---

## 3. Create & Mount Subvolumes

```bash
mount /dev/nvme0n1p3 /mnt
btrfs subvolume create /mnt/@
btrfs subvolume create /mnt/@home
btrfs subvolume create /mnt/@log
btrfs subvolume create /mnt/@pkg
btrfs subvolume create /mnt/@snapshots
umount /mnt

mount -o noatime,compress=zstd,subvol=@ /dev/nvme0n1p3 /mnt
mkdir -p /mnt/{efi,home,var/log,var/cache/pacman/pkg,.snapshots}
mount -o noatime,compress=zstd,subvol=@home /dev/nvme0n1p3 /mnt/home
mount -o noatime,compress=zstd,subvol=@log /dev/nvme0n1p3 /mnt/var/log
mount -o noatime,compress=zstd,subvol=@pkg /dev/nvme0n1p3 /mnt/var/cache/pacman/pkg
mount -o noatime,compress=zstd,subvol=@snapshots /dev/nvme0n1p3 /mnt/.snapshots
mount /dev/nvme0n1p1 /mnt/efi
swapon /dev/nvme0n1p2
```

---

## 4. Install Base System & Enter Chroot

*(Replace `amd-ucode` with `intel-ucode` on Intel CPUs.)*

```bash
pacstrap -K /mnt base linux linux-firmware amd-ucode btrfs-progs grub efibootmgr \
  networkmanager nvim zsh sudo snapper snap-pac grub-btrfs inotify-tools

genfstab -U /mnt >> /mnt/etc/fstab
arch-chroot /mnt
```

---

## 5. System Basics & User Setup

```bash
ln -sf /usr/share/zoneinfo/<Region>/<City> /etc/localtime
hwclock --systohc

vim /etc/locale.gen   # Uncomment: en_US.UTF-8 UTF-8
locale-gen
echo "LANG=en_US.UTF-8" > /etc/locale.conf
```

Configure console keymap:
```bash
vim /etc/vconsole.conf
```
```text
KEYMAP=us
```

Configure hostname and hosts:
```bash
echo "<hostname>" > /etc/hostname
vim /etc/hosts
```
```text
# Static table lookup for hostnames.
# See hosts(5) for details.
127.0.0.1       localhost
::1             localhost
127.0.1.1       <hostname>.localdomain <hostname>
```

Set passwords and create user with `zsh`:
```bash
passwd
useradd -m -G wheel -s /bin/zsh <username>
passwd <username>
EDITOR=vim visudo   # Uncomment: %wheel ALL=(ALL:ALL) ALL
```

---

## 6. Initramfs (`mkinitcpio`)

```bash
vim /etc/mkinitcpio.conf
```

Update `MODULES` and `HOOKS` (`sd-volatile` enables writable snapshot boots; `resume` enables automatic UEFI hibernation):
```text
MODULES=(btrfs)
HOOKS=(base systemd sd-volatile autodetect microcode modconf kms keyboard sd-vconsole block filesystems resume)
```

Rebuild initramfs:
```bash
mkinitcpio -P
```

---

## 7. Snapper & Writable Snapshot Boots

Initialize Snapper inside chroot (without D-Bus) and link `@snapshots`:
```bash
umount /.snapshots
rm -r /.snapshots
snapper --no-dbus -c root create-config /
btrfs subvolume delete /.snapshots
mkdir /.snapshots
mount -a
chmod 750 /.snapshots
```

Configure balanced retention limits (holds up to 47 automatic snapshots: 10 regular + 5 critical `pacman` pairs, plus 6 hourly, 7 daily, and 4 weekly timeline checkpoints):
```bash
vim /etc/snapper/configs/root
```
```ini
NUMBER_CLEANUP="yes"
NUMBER_LIMIT="20"
NUMBER_LIMIT_IMPORTANT="10"
TIMELINE_CREATE="yes"
TIMELINE_CLEANUP="yes"
TIMELINE_LIMIT_HOURLY="6"
TIMELINE_LIMIT_DAILY="7"
TIMELINE_LIMIT_WEEKLY="4"
TIMELINE_LIMIT_MONTHLY="0"
TIMELINE_LIMIT_YEARLY="0"
EMPTY_PRE_POST_CLEANUP="yes"
EMPTY_PRE_POST_MIN_AGE="3600"
```

Configure `grub-btrfs` to boot snapshots with a writable RAM overlay and skip hibernation resume:
```bash
vim /etc/default/grub-btrfs/config
```
```bash
GRUB_BTRFS_SNAPSHOT_KERNEL_PARAMETERS="systemd.volatile=overlay noresume"
```

Skip `systemd-remount-fs` during volatile snapshot boots:
```bash
mkdir -p /etc/systemd/system/systemd-remount-fs.service.d
vim /etc/systemd/system/systemd-remount-fs.service.d/override.conf
```
```ini
[Unit]
ConditionKernelCommandLine=!systemd.volatile
```

---

## 8. Install GRUB, Enable Services & Reboot

```bash
grub-install --target=x86_64-efi --efi-directory=/efi --bootloader-id=GRUB
grub-mkconfig -o /boot/grub/grub.cfg

systemctl enable NetworkManager snapper-timeline.timer snapper-cleanup.timer \
  btrfs-scrub@-.timer grub-btrfsd.service

exit
umount -R /mnt
swapoff -a
reboot
```
*(Remove the installation USB when the screen goes black.)*

---

## 9. First Boot: Base Snapshot & Verification

Log in as `<username>`, connect to Wi-Fi if needed (`nmcli device wifi connect "<SSID>" password "<PASS>"`), and create a permanent baseline snapshot:

```bash
sudo snapper -c root create -d "Base system"
sudo snapper -c root list
```

Quick checks:
- **Snapshot boot:** Reboot, select `Base system` from the GRUB snapshots menu, and run `findmnt /` (should show `FSTYPE=overlay` and `OPTIONS=rw`).
- **Hibernation:** From a normal boot, run `systemctl hibernate` and power back on to confirm your session restores cleanly.
- **Timers:** Confirm Snapper and monthly Btrfs scrub timers are scheduled with `systemctl list-timers 'snapper*' 'btrfs-scrub*'`.

---

## Reference

### 1. Native Btrfs Rollback & `@_broken` Cleanup
*(Note: `snapper list` does not work inside a volatile snapshot boot because `/` is an overlay—browse `/mnt/@snapshots/` directly after mounting `subvolid=5`.)*

From a working snapshot boot or an Arch Live USB:
```bash
sudo mount -o subvolid=5 /dev/nvme0n1p3 /mnt
ls /mnt/@snapshots/
sudo mv /mnt/@ /mnt/@_broken
sudo btrfs subvolume snapshot /mnt/@snapshots/<ID>/snapshot /mnt/@
sudo umount /mnt
sudo reboot
```

After rebooting into the restored system, refresh GRUB and delete `@_broken` (removing any nested systemd subvolumes first):
```bash
# If rolling back to a 'pre' snapshot leaves a stale pacman lock:
sudo rm -f /var/lib/pacman/db.lck

# Sync GRUB menu
sudo systemctl stop grub-btrfsd.service
sudo grub-mkconfig -o /boot/grub/grub.cfg
sudo systemctl start grub-btrfsd.service

# Delete @_broken
sudo mount -o subvolid=5 /dev/nvme0n1p3 /mnt
sudo btrfs subvolume list -o /mnt/@_broken
# If nested subvolumes exist (e.g., var/lib/portables or var/lib/machines), delete them first:
sudo btrfs subvolume delete /mnt/@_broken/var/lib/portables /mnt/@_broken/var/lib/machines
sudo btrfs subvolume delete /mnt/@_broken
sudo umount /mnt
```

### 2. Optional Fallback Kernel (`linux-lts`)
Pause `grub-btrfsd.service` before running `grub-mkconfig` manually so it does not race with `snap-pac`:
```bash
sudo systemctl stop grub-btrfsd.service
sudo pacman -S linux-lts
sudo grub-mkconfig -o /boot/grub/grub.cfg
sudo systemctl start grub-btrfsd.service
```

### 3. BIOS Note: Silencing `EFI_VOLUME_FULL` on Snapshot Boots
If booting from the GRUB snapshots submenu prints a cosmetic `EFI stub: WARNING: Failed to measure data for event 1: 0x800000000000000b`, the firmware's UEFI TPM event log buffer is overflowing due to `grub-btrfs.cfg` size. On a standalone Arch install (no Windows 11 / BitLocker or TPM-backed LUKS), disable **TPM On** / **TPM State** under **BIOS -> Security -> TPM Security** to silence it permanently.

### 4. Snapper & Btrfs Maintenance Cheatsheet
```bash
sudo snapper -c root list                          # List snapshots
sudo snapper -c root get-config                    # Print active config
sudo snapper -c root create -d "<description>"     # Create permanent snapshot
sudo snapper -c root delete <ID>                   # Delete snapshot (or range: 1-10)
sudo snapper -c root diff <ID1>..<ID2> <file>      # Diff a file between snapshots
sudo snapper -c root undochange <ID1>..<ID2> <file> # Revert a file live
sudo btrfs filesystem usage /                      # Check unallocated space & chunk health
sudo btrfs scrub status /                          # Check last monthly scrub result
```
