# Fedora NVIDIA Flatpak Fix

Quick fix for the "No Suitable Graphics Device" error in Bottles, Steam, and Lutris on Fedora. This happens when your system's NVIDIA driver version and Flatpak's runtime version get out of sync after a system update.

## How to use

Copy the command below and paste it into your terminal:

```bash
curl -s https://githubusercontent.com | bash
```

## What it does
1. **Updates Fedora**: Runs `dnf update` to ensure your kernel and drivers are current.
2. **Updates Flatpak**: Syncs your Flatpak runtimes.
3. **Clean Up**: Uninstalls old NVIDIA runtimes that are no longer compatible with your current driver.
4. **Auto-Match**: Identifies your exact `nvidia-smi` version and forces Flatpak to download the matching 64-bit and 32-bit drivers.
