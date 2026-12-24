#!/bin/bash
set -e
parted -s /dev/sda \
  mklabel gpt \
  mkpart EFI fat32 2MiB 1028MiB \
  set 1 esp on \
  mkpart swap linux-swap 1028MiB 4096MiB \
  mkpart root btrfs 4096MiB 100% 
mkfs.btrfs -f /dev/sda3 
mkswap /dev/sda2 
swapon /dev/sda2 
mkfs.fat -F 32 /dev/sda1 
mkdir -p /mnt/gentoo 
mount /dev/sda3 /mnt/gentoo 
mkdir -p /mnt/gentoo/efi 
mount /dev/sda1 /mnt/gentoo/efi 
chronyd -q 
cd /mnt/gentoo 
curl -fOSL https://distfiles.gentoo.org/releases/amd64/autobuilds/current-stage3-amd64-openrc/$(curl -fsSL https://distfiles.gentoo.org/releases/amd64/autobuilds/current-stage3-amd64-openrc/latest-stage3-amd64-openrc.txt | grep -Eom1 '[^ ]*stage3[^ ]*\.xz') && tar xpf stage3-*.tar.xz --xattrs-include='*.*' --numeric-owner -C /mnt/gentoo && sed -i 's/^COMMON_FLAGS=.*/COMMON_FLAGS="-march=native -O2 -pipe"/' /mnt/gentoo/etc/portage/make.conf && echo 'MAKEOPTS="-j6"' >> /mnt/gentoo/etc/portage/make.conf && cp --dereference /etc/resolv.conf /mnt/gentoo/etc/ && arch-chroot /mnt/gentoo <<'EOF'
set -e
export PS1="(You are in chroot) ${PS1}"
emerge-webrsync
eselect profile set default/linux/amd64/23.0/desktop/plasma
getuto
echo 'ACCEPT_LICENSE="@FREE @BINARY-REDISTRIBUTABLE"' >> /etc/portage/make.conf
emerge --verbose --update --deep --newuse --getbinpkg @world
emerge --depclean
ln -sf /usr/share/zoneinfo/Asia/Jerusalem /etc/localtime
sed -i 's/^#en_US.U.*/en_US.UTF-8 UTF-8/' /etc/locale.gen
locale-gen
env-update && source /etc/profile && export PS1="(You are in chroot) ${PS1}"
emerge sys-kernel/linux-firmware
emerge sys-firmware/sof-firmware
echo 'Dont Forget to install a micro code depending on your cpu'
echo 'emerge sys-firmware/intel-microcode if intel'
echo 'if amd do proceed as normal'
echo 'sys-kernel/installkernel dracut grub' | tee /etc/portage/package.use/installkernel
emerge sys-kernel/installkernel
echo 'USE="dist-kernel networkmanager"' >> /etc/portage/make.conf
emerge sys-kernel/gentoo-kernel-bin
emerge sys-fs/genfstab
echo gentoo > /etc/hostname
emerge net-misc/networkmanager
rc-update add NetworkManager default
emerge app-admin/sysklogd
rc-update add sysklogd default
emerge sys-process/cronie
rc-update add cronie default
emerge sys-apps/mlocate
emerge net-misc/chrony
rc-update add chronyd default
emerge sys-fs/dosfstools
emerge sys-fs/ntfs3g
emerge sys-fs/btrfs-progs
emerge sys-fs/e2fsprogs
emerge sys-block/io-scheduler-udev-rules
echo 'GRUB_PLATFORMS="efi-64"' >> /etc/portage/make.conf
emerge sys-boot/grub
grub-install --efi-directory=/efi --removable
grub-mkconfig -o /boot/grub/grub.cfg
emerge media-video/pipewire media-video/wireplumber
emerge -g kde-plasma/plasma-meta gui-apps/sddm
emerge -g x11-terms/kitty
emerge www-client/firefox-bin
emerge gui-libs/display-manager-init
sed -i 's/^DISPLAYMANAGER=".*"/DISPLAYMANAGER="sddm"/' /etc/conf.d/display-manager
rc-update add display-manager default
emerge app-portage/gentoolkit
emerge app-crypt/gnupg
emerge -g app-editors/vim
emerge -g app-misc/gentoo
emerge net-misc/curl
emerge net-misc/wget
emerge -g dev-vcs/git
emerge -g app-containers/docker app-containers/docker-compose
useradd -mG wheel user
echo 'user:user' | chpasswd
cd /home/user/Downloads
touch 'Change username and password!'
EOF
genfstab -U /mnt/gentoo > /mnt/gentoo/etc/fstab
echo 'root:root' | arch-chroot /mnt/gentoo chpasswd
cd
umount -R /mnt/gentoo
reboot
