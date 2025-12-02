# 🍎 macOS Theme Installer for KDE Plasma

![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![KDE Plasma](https://img.shields.io/badge/KDE_Plasma-1D99F3?style=for-the-badge&logo=kde&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)

Transform your Arch Linux (KDE Plasma) desktop into a beautiful macOS-like experience with a single script.  
Automates the installation of the **WhiteSur** theme, icons, and **Bibata** cursor.

---

## ✨ Features

| Feature | Description |
| :--- | :--- |
| 🎨 **WhiteSur Theme** | Installs the popular macOS Big Sur/Monterey style theme |
| 🖼️ **WhiteSur Icons** | Matches the theme with a complete icon set |
| 🖱️ **Bibata Cursor** | Installs the modern `Bibata-Modern-Classic` cursor |
| ⚙️ **Auto-Apply** | Automatically applies theme, icons, and cursor settings |
| 🔄 **Auto-Restart** | Restarts Plasma Shell to apply changes instantly |

---

## 📦 Installation

### 1. Save the script
Create a file named `install-macos-theme.sh` and paste the script content into it.

### 2. Make it executable
```bash
chmod +x install-macos-theme.sh
```

### 3. Run it
```bash
./install-macos-theme.sh
```

---

## 🔧 What does this script do?

1.  **Installs Bibata Cursor**: Uses `pacman` to install `bibata-cursor-theme`.
2.  **Downloads WhiteSur Theme**: Clones the `WhiteSur-kde` repository to `/tmp`.
3.  **Installs Theme**: Runs the official installer with `--color light`.
4.  **Downloads WhiteSur Icons**: Clones the `WhiteSur-icon-theme` repository.
5.  **Installs Icons**: Runs the official installer.
6.  **Applies Settings**:
    *   Sets Global Theme to `WhiteSur`
    *   Sets Icon Theme to `WhiteSur`
    *   Sets Cursor Theme to `Bibata-Modern-Classic`
7.  **Restarts Plasma**: Refreshes the desktop shell to show changes immediately.

---

## ⚠️ Requirements

*   **Arch Linux** (or derivatives like Garuda, Manjaro, EndeavourOS)
*   **KDE Plasma** Desktop Environment
*   `git` and `sudo` privileges

---

---

## ❤️ Credits

*   [WhiteSur KDE Theme](https://github.com/vinceliuice/WhiteSur-kde) by vinceliuice
*   [WhiteSur Icon Theme](https://github.com/vinceliuice/WhiteSur-icon-theme) by vinceliuice
*   [Bibata Cursor](https://github.com/ful1e5/Bibata_Cursor) by ful1e5
