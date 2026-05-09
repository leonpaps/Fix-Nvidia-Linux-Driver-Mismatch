#!/bin/bash
# Universal NVIDIA & Flatpak Sync Tool

echo "🚀 Identifying Distro and updating system packages..."
if [ -f /etc/fedora-release ]; then
    sudo dnf update -y
elif [ -f /etc/debian_version ]; then
    sudo apt update && sudo apt upgrade -y
elif [ -f /etc/arch-release ]; then
    sudo pacman -Syu --noconfirm
else
    echo "⚠️ Unknown distro. Skipping system update, proceeding to Flatpak sync..."
fi

echo "📦 Syncing Flatpak runtimes..."
flatpak update -y

echo "🧹 Removing broken or mismatched NVIDIA runtimes..."
flatpak uninstall --unused -y

# Get current host driver version
if ! command -v nvidia-smi &> /dev/null; then
    echo "❌ NVIDIA Driver not detected. Is it installed?"
    exit 1
fi

HOST_VER=$(nvidia-smi --query-gpu=driver_version --format=csv,noheader)
echo "✅ Host NVIDIA Driver detected: $HOST_VER"

# Format version for flatpak (strips extra dots for the ID)
# Most Flatpak runtimes use the major-minor-patch format (e.g., 580-159-03)
CLEAN_VER=$(echo $HOST_VER | tr '.' '-')

echo "Checking for matching Flatpak runtimes..."
flatpak install flathub org.freedesktop.Platform.GL.nvidia-$CLEAN_VER -y
flatpak install flathub org.freedesktop.Platform.GL32.nvidia-$CLEAN_VER -y

echo "🎉 Driver sync complete. Restart your apps or PC to apply changes."
