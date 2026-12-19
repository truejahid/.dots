# Arch Linux Post-Installation Guide

A clean post-install configuration for an AMD laptop running Hyprland, assuming your packages are already installed via your package script and `/bin/zsh` is already your default shell.

---

## 1. Enable Services

Enable audio (PipeWire) and power profiles:
```bash
systemctl --user enable --now pipewire pipewire-pulse wireplumber
sudo systemctl enable --now power-profiles-daemon.service
```

---

## 2. AMD Hardware Fixes (Smooth Suspend)

### Blacklist AMD Sensor Fusion Hub (`amd_sfh`)
Create the modprobe blacklist:
```bash
sudo nvim /etc/modprobe.d/blacklist-amd-sfh.conf
```
```text
blacklist amd_sfh
blacklist amd_sfh_tabletmode
```

Unload immediately, rebuild initramfs so it applies at early boot, and verify:
```bash
sudo modprobe -r amd_sfh_tabletmode amd_sfh
sudo mkinitcpio -P
lsmod | grep amd_sfh   # Expected: no output
```

### Unbind AMD PMC Platform Device (`AMDI0007:00`)
Use an event-driven `udev` rule instead of a polling service so the device is unbound immediately when `amd_pmc` binds:
```bash
sudo nvim /etc/udev/rules.d/99-unbind-amd-pmc.rules
```
```udev
ACTION=="bind", SUBSYSTEM=="platform", KERNEL=="AMDI0007:00", RUN+="/bin/sh -c 'echo AMDI0007:00 > /sys/bus/platform/drivers/amd_pmc/unbind'"
```

Reload `udev` rules, trigger the unbind now, and verify:
```bash
sudo udevadm control --reload-rules
echo AMDI0007:00 | sudo tee /sys/bus/platform/drivers/amd_pmc/unbind
ls -la /sys/bus/platform/drivers/amd_pmc/   # Expected: AMDI0007:00 symlink is gone
```

---

## 3. Power, Lid Switch & Hibernation

### Minimize Hibernation Image Size
Set `/sys/power/image_size` to `0` for the smallest possible hibernation image (faster suspend-to-disk and lower swap usage):
```bash
sudo nvim /etc/tmpfiles.d/hibernation_image_size.conf
```
```text
w /sys/power/image_size - - - - 0
```

Apply immediately and verify:
```bash
sudo systemd-tmpfiles --create /etc/tmpfiles.d/hibernation_image_size.conf
cat /sys/power/image_size   # Expected: 0
```

### `systemd-logind` Lid & Power Key (`suspend-then-hibernate`)
Configure power key and lid switch behavior:
```bash
sudo mkdir -p /etc/systemd/logind.conf.d
sudo nvim /etc/systemd/logind.conf.d/99-power.conf
```
```ini
[Login]
HandlePowerKey=suspend-then-hibernate
HandleLidSwitch=suspend-then-hibernate
HandleLidSwitchExternalPower=suspend-then-hibernate
HoldoffTimeoutSec=0
```

Set the delay before suspend transitions to hibernation:
```bash
sudo mkdir -p /etc/systemd/sleep.conf.d
sudo nvim /etc/systemd/sleep.conf.d/99-sleep.conf
```
```ini
[Sleep]
HibernateDelaySec=45min
```

Reload `systemd-logind` (safe—will not close your Hyprland session) and verify:
```bash
sudo systemctl reload systemd-logind.service
systemd-analyze cat-config systemd/logind.conf | tail -n 10
```

### UPower Critical Battery Hibernation
Create the UPower drop-in config:
```bash
sudo mkdir -p /etc/UPower/UPower.conf.d
sudo nvim /etc/UPower/UPower.conf.d/99-hibernate.conf
```
```ini
[UPower]
UsePercentageForPolicy=true
PercentageLow=15
PercentageCritical=10
PercentageAction=5
CriticalPowerAction=Hibernate
```

Restart UPower and verify the active critical action:
```bash
sudo systemctl restart upower.service
busctl call org.freedesktop.UPower /org/freedesktop/UPower org.freedesktop.UPower GetCriticalAction
# Expected: s "Hibernate"
```

---

## 4. GRUB Default Kernel (If `linux-lts` Is Installed)

Prevent GRUB from defaulting to `linux-lts` due to alphabetical sorting by adding `GRUB_TOP_LEVEL` directly below `GRUB_DEFAULT=0`:
```bash
sudo nvim /etc/default/grub
```
```bash
GRUB_TOP_LEVEL="/boot/vmlinuz-linux"
```

Regenerate GRUB safely (pausing `grub-btrfsd` to avoid a rebuild race):
```bash
sudo systemctl stop grub-btrfsd.service
sudo grub-mkconfig -o /boot/grub/grub.cfg
sudo systemctl start grub-btrfsd.service
```

---

## 5. Shell & Terminal

### Oh My Zsh & `zsh-autosuggestions`
Sources: [Oh My Zsh](https://ohmyz.sh/) · [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone https://github.com/zsh-users/zsh-autosuggestions.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
```

Enable the plugin in `~/.zshrc`:
```bash
nvim ~/.zshrc
```
```bash
plugins=(git zsh-autosuggestions)
```

### Kitty Theme
Source: [Kitty Themes](https://sw.kovidgoyal.net/kitty/kittens/themes/)

```bash
kitten themes --reload-in=all Moonfly
```

---

## 6. Desktop & Hyprland

### GTK Dark Mode, Themes & Window Buttons
```bash
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'
gsettings set org.gnome.desktop.wm.preferences button-layout ':'
```

### Start & Exit Hyprland (Manual)
```bash
# Start from TTY
start-hyprland > /dev/null 2>&1

# Exit session
hyprctl dispatch 'hl.dsp.exit()'
```