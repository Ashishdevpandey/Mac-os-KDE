#!/bin/bash

echo "=========================================="
echo "  macOS Theme Installation Script"
echo "=========================================="
echo ""

# Install Bibata cursor theme
echo "[1/5] Installing Bibata cursor theme..."
sudo pacman -S --noconfirm bibata-cursor-theme
echo "✓ Bibata cursor installed"
echo ""

# Clone and install WhiteSur KDE theme
echo "[2/5] Downloading WhiteSur KDE theme..."
cd /tmp
rm -rf WhiteSur-kde
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-kde.git
echo "✓ Downloaded"
echo ""

echo "[3/5] Installing WhiteSur KDE theme..."
/tmp/WhiteSur-kde/install.sh --color light
echo "✓ Theme installed"
echo ""

# Clone and install WhiteSur icons
echo "[4/5] Downloading WhiteSur icons..."
rm -rf WhiteSur-icon-theme
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-icon-theme.git
echo "✓ Downloaded"
echo ""

echo "[5/5] Installing WhiteSur icons..."
/tmp/WhiteSur-icon-theme/install.sh -a
echo "✓ Icons installed"
echo ""

# Apply theme and icons
echo "Applying theme, icons, and cursor..."
lookandfeeltool -a com.github.vinceliuice.WhiteSur
kwriteconfig6 --file ~/.config/kdeglobals --group Icons --key Theme WhiteSur
plasma-apply-cursortheme Bibata-Modern-Classic

# Restart Plasma shell
echo "Restarting Plasma shell..."
systemctl --user restart plasma-plasmashell.service

echo ""
echo "=========================================="
echo "  ✓ Installation Complete!"
echo "=========================================="
echo ""
echo "Your system now has:"
echo "  • WhiteSur theme (macOS-style light)"
echo "  • WhiteSur icons"
echo "  • Bibata Modern Classic cursor"
echo ""
echo "Enjoy your macOS-themed KDE!"
