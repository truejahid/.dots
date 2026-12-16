# enable audio services
systemctl --user enable --now pipewire pipewire-pulse wireplumber
sudo systemctl enable --now power-profiles-daemon.service

[source](https://wiki.archlinux.org/title/Command-line_shell#Changing_your_default_shell)

# to list all installed shell
chsh -l

# to set one as default for user
chsh -s /full/path/to/shell

# verify after reboot
echo $SHELL


[source](https://ohmyz.sh/)

# install oh-my-zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

[source](https://github.com/zsh-users/zsh-autosuggestions)

git clone https://github.com/zsh-users/zsh-autosuggestions.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions


# File: /etc/default/grub
# Add this directly below GRUB_DEFAULT=0 when both linux and linux-lts are installed.
# Prevents GRUB from defaulting to linux-lts due to alphabetical sorting:
GRUB_TOP_LEVEL="/boot/vmlinuz-linux"

# Apply changes with:
# sudo grub-mkconfig -o /boot/grub/grub.cfg


[source](https://sw.kovidgoyal.net/kitty/kittens/themes/)

# apply moonfly colors to kitty
kitten themes --reload-in=all Moonfly


# remove close icon
gsettings set org.gnome.desktop.wm.preferences button-layout ':'


# Minimize kernel hibernation image size (0 = smallest possible image for faster suspend-to-disk & lower swap usage)
sudo nvim /etc/tmpfiles.d/hibernation_image_size.conf   # Add: w /sys/power/image_size - - - - 0
sudo systemd-tmpfiles --create /etc/tmpfiles.d/hibernation_image_size.conf  # Apply immediately (runs at boot automatically)
cat /sys/power/image_size  # Verify active value (0)


# enable dark mode
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'


# UPower Critical Battery Hibernation Setup (Arch Linux)

1. Install and enable UPower:
   sudo pacman -S upower
   sudo systemctl enable --now upower.service

2. Create drop-in configuration:
   sudo mkdir -p /etc/UPower/UPower.conf.d
   sudo nvim /etc/UPower/UPower.conf.d/99-hibernate.conf

   Add:
   [UPower]
   UsePercentageForPolicy=true
   PercentageLow=15
   PercentageCritical=10
   PercentageAction=5
   CriticalPowerAction=Hibernate

3. Restart UPower and verify active critical action:
   sudo systemctl restart upower.service
   busctl call org.freedesktop.UPower /org/freedesktop/UPower org.freedesktop.UPower GetCriticalAction
   # Expected output: s "Hibernate"


# systemd-logind Power & Lid Switch Setup (Arch Linux)

1. Create drop-in configuration directory and file:
   sudo mkdir -p /etc/systemd/logind.conf.d
   sudo nvim /etc/systemd/logind.conf.d/99-power.conf

   Add:
   [Login]
   HandlePowerKey=suspend-then-hibernate
   HandleLidSwitch=suspend-then-hibernate
   HandleLidSwitchExternalPower=suspend-then-hibernate
   HoldoffTimeoutSec=0

2. Optional: Set delay before suspend transitions to hibernate (/etc/systemd/sleep.conf.d/99-sleep.conf):
   sudo mkdir -p /etc/systemd/sleep.conf.d
   sudo nvim /etc/systemd/sleep.conf.d/99-sleep.conf

   Add:
   [Sleep]
   HibernateDelaySec=45min

3. Reload logind and verify settings (note: reloading logind does not close your Hyprland session):
   sudo systemctl reload systemd-logind.service
   systemd-analyze cat-config systemd/logind.conf | tail -n 10


# Unbind AMD PMC Platform Device Service (Arch Linux)

1. Create systemd unit file:
   sudo nvim /etc/systemd/system/unbind-amd-pmc.service

   Add:
   [Unit]
   Description=Unbind AMD PMC platform device
   After=systemd-modules-load.service systemd-udev-trigger.service

   [Service]
   Type=oneshot
   ExecStart=/usr/bin/sh -c 'until [ -L /sys/bus/platform/drivers/amd_pmc/AMDI0007:00 ]; do sleep 0.1; done; echo AMDI0007:00 > /sys/bus/platform/drivers/amd_pmc/unbind'
   TimeoutStartSec=15s
   RemainAfterExit=yes

   [Install]
   WantedBy=multi-user.target

2. Reload systemd, enable, and start the service:
   sudo systemctl daemon-reload
   sudo systemctl enable --now unbind-amd-pmc.service

3. Verify service status and confirm device is unbound:
   systemctl status unbind-amd-pmc.service
   ls -la /sys/bus/platform/drivers/amd_pmc/
   # Expected: AMDI0007:00 symlink is no longer present


# Blacklist AMD Sensor Fusion Hub (amd_sfh) Modules (Arch Linux)

1. Create modprobe blacklist configuration:
   sudo nvim /etc/modprobe.d/blacklist-amd-sfh.conf

   Add:
   blacklist amd_sfh
   blacklist amd_sfh_tabletmode

2. Unload the modules immediately (optional, avoids rebooting right now):
   sudo modprobe -r amd_sfh_tabletmode amd_sfh

3. Regenerate initramfs so the blacklist applies at early boot:
   sudo mkinitcpio -P

4. Verify modules are no longer loaded:
   lsmod | grep amd_sfh
   # Expected: no output


# start and exit hyprland
start-hyprland > /dev/null 2>&1
hyprctl dispatch 'hl.dsp.exit()'
