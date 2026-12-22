This is a "one line" script to install gentoo, it may require changes depending on if you want a different desktop/init system/storage devices
It may get outdated at some point if the mighty gentoo team changes stuff like a profile version so look out for that
feel free to edit as much as you feel, I made it so I don't have to do long installs for my stuff

# ===HOW TO USE===

## Relevant info down below!

To run the script type: bash gentoo.sh

You get the script by git cloning this repository: git clone https://github.com/Terezi-Pyrope413/Gentoo_one_liner

You have to be in UEFI, the disk will be labeled as GPT and an EFI partition will be created
change it if you don't like it that way, I'm simply catering to my own needs

I couldn't be bothered to add a way to detect the disk drivers, so you'll have to change that yourself
the one set in the script is sda (/dev/sda), so if you use an NVME or anything else, change it

If it doesn't work, as I said it's either outdated or you got something wrong, mostly likely the first
second if you didn't change to UEFI or modify the script

If it is relevant to you, only the KDE installation is binary and the update, also you need to set your own user
I didn't set one for you because why would I?

If it doesn't work and you're sure you did everything right, leave an angry comment, maybe I'll try to fix your issue

yeeah
