### dosbox2shell
A Linux local privilege escalation script that abuses a SUID bit on the dosbox binary to obtain root privileges.
![Alt Text](images/example1.gif)
#### Overview
This script automates privilege escalation by exploiting DOSBox when it has SUID permissions. It mounts the root filesystem and modifies /etc/sudoers to grant the current user passwordless sudo access.
Originally developed for the "Nukem" Proving Grounds lab on OffSec.
### Why I made this tool
The GTFOBins entry for DOSBox SUID exploitation provides the concept but lacks a clear, actionable example for priv-esc. This script automates the process for penetration testing scenarios where this misconfiguration is discovered.

This tool was built for ethical hacking purposes only.
