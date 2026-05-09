# Universal NVIDIA Flatpak Fix

A one-liner utility to fix the "No Suitable Graphics Device" error in **Bottles**, **Steam**, and **Lutris**. This script resolves issues where your system's NVIDIA driver and Flatpak's internal runtimes get out of sync after an update.

Works on **Fedora**, **Ubuntu**, **Debian**, **Arch**, and any other distro using Flatpak.

## Quick Start

Copy and paste this command into your terminal to fix your drivers instantly:

```bash
curl -s https://githubusercontent.com | bash
```

## What This Script Does
1. **Detects Your Distro**: Automatically uses the correct package manager (`dnf`, `apt`, or `pacman`) to update your system host drivers.
2. **Updates Flatpak**: Syncs your Flatpak environment.
3. **Purges Old Runtimes**: Removes legacy NVIDIA Flatpak libraries that often cause 3D initialization conflicts.
4. **Forces Alignment**: Identifies your exact `nvidia-smi` version and installs the matching 64-bit and 32-bit (for older games like Red Alert 2) runtimes.

*Note: Replace `YOUR_USERNAME/YOUR_REPO` in the command above with your actual GitHub path after uploading.*
