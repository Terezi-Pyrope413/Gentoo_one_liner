# --DO NOT RUN UNLESS YOU'RE INSTALLING DO NOT RUN IT'LL WIPE EVERYTHING--

It may get outdated at some point if the mighty gentoo team changes stuff like a profile version so look out for that
feel free to edit as much as you feel, I made it so I don't have to do long installs for my stuff

# ===HOW TO USE===

To run the script type: bash gentoo.sh

You get the script by git cloning this repository: git clone https://github.com/Terezi-Pyrope413/Gentoo_one_liner

Base user is literally 

USERNAME: user
PASSWORD: user

root is 

USERNAME: root
PASSWORD: root

so change it!!!

You have to be in UEFI, the disk will be labeled as GPT and an EFI partition will be created
change it if you don't like it that way, I'm simply catering to my own needs

the disk set in the script is sda (/dev/sda), so if you use an NVME or anything else, change it

If it doesn't work, as I said it's either outdated or you got something wrong, mostly likely the first
second if you didn't change to UEFI or modify the script

If it doesn't work and you're sure you did everything right, leave an angry comment, maybe I'll try to fix your issue

## TLDR

CLONE TO SYSTEM VIA: git clone https://github.com/Terezi-Pyrope413/Gentoo_one_liner

OR CURL IT: curl -fOSL https://github.com/Terezi-Pyrope413/Gentoo_one_liner/blob/main/gentoo.sh

OR WGET IT: wget https://github.com/Terezi-Pyrope413/Gentoo_one_liner/blob/main/gentoo.sh

MUST BE ON UEFI WITH GPT DISK LABEL AND SDA DISKS, MODIFY SCRIPT IF INCORRECT TO YOU

COMES WITH KDE PLASMA AND SDDM, NO USER SO NEED TO alt+ctrl+f1 OR OTHER F BUTTONS TO SWITCH TO TTY

USERNAME: user
PASSWORD: user

OR

USERNAME: root
PASSWORD: root

ADD -g TO 'emerge package-type/package' IF WANT BINARY PACKAGES VERY FAST

SOME STUFF WILL COMPILE ANYWAY SO BEWARE

FASTFETCH: emerge --ask app-misc/fastfetch

HYFETCH: emerge --ask app-misc/hyfetch

OPENRC NO SYSTEMD

FOR MORE INQUIRIES ON GENTOO STOP READING IMMEDIATLY AND VISIT THEIR WIKI
