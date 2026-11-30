# Global Config — Arch Linux & Hyprland Dotfiles

A modular, symlink-driven desktop configuration for **Arch Linux** running on **Wayland** with **Hyprland**. Designed for keyboard-centric productivity, dynamic system-wide theme switching, and clean terminal aesthetics without desktop notification bloat.

---

## Preview

> *Add screenshots or a screen recording showcasing `change_theme.sh` and `change_wallpaper.sh` switching across themes (`gengar`, `everforest`, `gruvbox`).*

---

## Repository Structure

```text
global-config/
├── cava/                       # Audio visualizer config and custom .frag shaders
├── hypr/                       # Hyprland compositor settings, keybindings, window rules & monitors
├── kitty/                      # Kitty terminal configuration and font/padding rules
├── scripts/
│   ├── change_theme.sh         # Dynamic system-wide theme switcher (Rofi-integrated)
│   └── change_wallpaper.sh     # Wallpaper selector and live reloader
├── themes/                     # Color palettes and theme assets (gengar, everforest, gruvbox)
└── waybar/                     # Status bar layout, custom modules, and CSS styling
```

---

## Core Components & Stack

| Component | Tool | Role |
| :--- | :--- | :--- |
| **Window Manager** | `Hyprland` | Dynamic tiling Wayland compositor with multi-monitor & hybrid GPU support |
| **Status Bar** | `Waybar` | Minimalist top bar with workspace indicators, audio, network, and system metrics |
| **Terminal Emulator** | `Kitty` | GPU-accelerated terminal paired with `Starship` prompt and `Yazi` file manager |
| **App Launcher / Menus** | `Rofi (Wayland)` | Application launcher and interactive menu frontend for theme/wallpaper scripts |
| **Audio Visualizer** | `Cava` | Real-time console audio visualizer with custom GLSL fragment shaders (`.frag`) |
| **Shell Automation** | `Bash` | Custom scripts handling symlink swaps, config reloads, and live wallpaper transitions |

---

## Key Features

* **Live Theme Switching (`scripts/change_theme.sh`):** Dynamically updates color schemes across Hyprland borders, Waybar, Kitty, Rofi, and Cava in a single Rofi menu selection—featuring curated presets including **Gengar**, **Everforest**, and **Gruvbox**.
* **Dynamic Wallpaper Management (`scripts/change_wallpaper.sh`):** Interactive wallpaper switching with instant background updates.
* **Hybrid Graphics & External Display Ready:** Configured for AMD integrated graphics (`amdgpu`) Wayland rendering with discrete NVIDIA GPU offloading and external monitor scaling.
* **Keyboard-First Workflow:** Optimized for Dvorak (`us(dvorak)`) and split ergonomic mechanical keyboards (Corne v4.1 / QMK) with streamlined `Super`-based window management.

---

## Installation & Symlink Setup

1. **Clone the repository into your home directory:**
   * `git clone [https://github.com/zincronit/Global-config.git](https://github.com/zincronit/Global-config.git) ~/global-config`

2. **Grant execution permissions to the automation scripts:**
   * `chmod +x ~/global-config/scripts/*.sh`

3. **Backup existing configurations and create symlinks into `~/.config`:**
   * `ln -sfn ~/global-config/hypr ~/.config/hypr`
   * `ln -sfn ~/global-config/waybar ~/.config/waybar`
   * `ln -sfn ~/global-config/kitty ~/.config/kitty`
   * `ln -sfn ~/global-config/cava ~/.config/cava`

4. **Reload Hyprland:**
   * `hyprctl reload`

---

## Dependencies

* **Core:** `hyprland`, `waybar`, `kitty`, `rofi-wayland`, `cava`
* **CLI & Shell Utilities:** `bash`, `starship`, `yazi`, `btop`, `fastfetch`
* **Fonts:** JetBrainsMono Nerd Font (or preferred Nerd Font for Waybar/Starship glyphs)
