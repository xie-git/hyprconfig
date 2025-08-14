# Hyprland Configuration with Dynamic Theme System

A sophisticated Hyprland window manager configuration featuring a dynamic theme system, comprehensive keybindings, and optimized settings for productivity and aesthetics.

## Features

### Dynamic Theme System
- **Hot-swappable themes** - Switch between themes on-the-fly without restarting
- **Multiple pre-configured themes:**
  - **Cyberpunk** - Neon aesthetic with vibrant RGB borders and animated effects
  - **Minimal** - Clean, distraction-free design for productivity
  - **macOS** - Apple-inspired aesthetics with smooth animations
  - **Retro** - Windows 95 nostalgic theme with classic snap animations
- **Theme metadata system** - JSON-based theme registry with descriptions and color schemes
- **GTK integration** - Matching GTK3/GTK4 configurations per theme

### Window Management
- **Advanced animations** - Custom bezier curves for smooth window transitions
- **Smart gaps and borders** - Theme-specific spacing and border configurations
- **Workspace management** - 10 workspaces with visual overview via Hyprexpo
- **Window groups** - Tab-based window grouping support
- **Picture-in-Picture mode** - Quick floating window positioning

### System Integration
- **NVIDIA GPU optimization** - Configured for dGPU mode with proper environment variables
- **Idle management** - Auto-lock after 30 minutes, suspend after 1 hour
- **Lock screen** - Blurred screenshot background with custom styling
- **Clipboard history** - Integration with cliphist for clipboard management

## File Structure

```
~/.config/hypr/
├── hyprland.conf           # Main configuration file
├── hyprbinds.conf          # Comprehensive keybindings
├── hypridle.conf           # Idle and power management
├── hyprlock.conf           # Lock screen configuration
├── env.conf                # Environment variables (GPU settings)
├── .current-theme          # Active theme indicator
├── .theme-metadata.json    # Theme registry and metadata
├── .gitignore              # Git ignore rules
└── themes/                 # Theme configurations
    ├── cyberpunk.conf      # Cyberpunk theme settings
    ├── minimal.conf        # Minimal theme settings
    ├── macOS.conf          # macOS theme settings
    ├── retro.conf          # Retro/Win95 theme settings
    ├── gtk-configs/        # GTK theme configurations
    │   ├── cyberpunk/      # Cyberpunk GTK settings
    │   └── retro/          # Retro GTK settings
    └── previews/           # Theme preview images (SVG)
```

## Key Bindings

### Essential Controls
| Keybind | Action |
|---------|--------|
| `SUPER + Return` | Open terminal (Kitty) |
| `SUPER + Space` | Application launcher |
| `SUPER + Q` | Close active window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + V` | Toggle floating |
| `SUPER + L` | Lock screen |

### Workspace Navigation
| Keybind | Action |
|---------|--------|
| `SUPER + [1-9,0]` | Switch to workspace 1-10 |
| `SUPER + Shift + [1-9,0]` | Move window to workspace |
| `SUPER + Tab` | Hyprexpo workspace overview |
| `SUPER + grave` | Toggle special workspace |

### Application Launchers
| Keybind | Action |
|---------|--------|
| `SUPER + B` | Launch Chromium |
| `SUPER + Shift + B` | Launch Firefox |
| `SUPER + D` | Launch VS Code |
| `SUPER + E` | File manager (Nemo) |
| `SUPER + K` | Claude AI assistant |
| `SUPER + =` | HyprCalc calculator |

### Utility Functions
| Keybind | Action |
|---------|--------|
| `SUPER + T` | Theme switcher |
| `SUPER + Shift + W` | Wallpaper switcher |
| `SUPER + C` | Color picker |
| `SUPER + Shift + R` | Reload Hyprland config |
| `SUPER + Shift + V` | Clipboard history |

### Screenshots
| Keybind | Action |
|---------|--------|
| `Print` | Screenshot area to clipboard |
| `Shift + Print` | Full screen to clipboard |
| `SUPER + Shift + S` | Save area screenshot to Nextcloud |
| `SUPER + Alt + S` | Save full screenshot to Nextcloud |

### Media Controls
| Keybind | Action |
|---------|--------|
| `F1` | Toggle mute |
| `F2/F3` | Keyboard backlight control |
| `F4` | Wallpaper switcher |
| `F7/F8` | Screen brightness |
| `XF86Audio*` | Volume/media controls |

### Window Focus & Resize
| Keybind | Action |
|---------|--------|
| `SUPER + Arrow Keys` | Move focus |
| `SUPER + Shift + Arrow Keys` | Resize window |
| `SUPER + Mouse` | Move/resize windows |

## Theme Details

### Cyberpunk Theme
- **Style**: Neon-lit futuristic aesthetic
- **Borders**: Animated RGB gradient (Pink → Cyan → Purple)
- **Animations**: Elastic and wobbly effects with dramatic transitions
- **Opacity**: 90% active, 85% inactive windows
- **Blur**: Enabled with vibrancy effects
- **Use Case**: Gaming, creative work, eye-candy focused

### Minimal Theme
- **Style**: Clean, distraction-free environment
- **Borders**: Subtle gray borders (2px)
- **Animations**: Simple, quick transitions
- **Opacity**: 95% active, 90% inactive
- **Blur**: Minimal blur for performance
- **Use Case**: Productivity, coding, focused work

### macOS Theme
- **Style**: Apple-inspired design language
- **Borders**: No borders for clean look
- **Animations**: Smooth macOS-style curves
- **Opacity**: Nearly opaque (100% active)
- **Blur**: Heavy blur with high vibrancy
- **Use Case**: Users familiar with macOS, design work

### Retro Theme
- **Style**: Windows 95 nostalgic design
- **Borders**: Classic 2px solid borders
- **Animations**: Instant snap animations
- **Opacity**: Fully opaque windows
- **Blur**: Disabled for authentic retro feel
- **Use Case**: Nostalgia, low-resource systems

## Dependencies

### Core Components
- `hyprland` - The Wayland compositor
- `waybar` - Status bar
- `kitty` - Terminal emulator
- `wofi` - Application launcher
- `swww` - Wallpaper daemon
- `dunst` - Notification daemon

### Utilities
- `hyprlock` - Screen locker
- `hypridle` - Idle management daemon
- `hyprpicker` - Color picker
- `grim` & `slurp` - Screenshot tools
- `wl-clipboard` - Clipboard utilities
- `cliphist` - Clipboard history manager
- `brightnessctl` - Brightness control
- `playerctl` - Media player control
- `pavucontrol` - Audio control GUI

### Optional Tools
- `btop` - System monitor
- `lazygit` - Git TUI
- `swappy` - Screenshot annotation
- `polkit-kde-authentication-agent-1` - Authentication dialogs

## Installation

1. **Clone the repository:**
```bash
git clone git@github.com:xie-git/hyprconfig.git ~/.config/hypr
```

2. **Install dependencies:**
```bash
# Arch Linux
sudo pacman -S hyprland waybar kitty wofi swww dunst hyprlock hypridle \
               grim slurp wl-clipboard brightnessctl playerctl pavucontrol \
               btop polkit-kde-agent

# Install from AUR (using yay)
yay -S hyprpicker-git cliphist swappy
```

3. **Set up environment:**
- Adjust GPU settings in `env.conf` based on your hardware
- Modify monitor configuration in `hyprland.conf` if needed

4. **Launch Hyprland:**
```bash
Hyprland
```

## Customization

### Adding New Themes

1. Create a new theme file in `themes/`:
```bash
cp themes/minimal.conf themes/mytheme.conf
```

2. Edit theme settings (borders, gaps, animations, etc.)

3. Add theme metadata to `.theme-metadata.json`:
```json
"mytheme": {
  "description": "My custom theme",
  "category": "Custom",
  "primary_color": "#hexcolor",
  "accent_color": "#hexcolor"
}
```

4. Switch to your theme:
```bash
echo "mytheme" > ~/.config/hypr/.current-theme
hyprctl reload
```

### Modifying Keybindings

Edit `hyprbinds.conf` to customize keybindings. The file is well-organized with sections for:
- Window management
- Focus navigation
- Workspace management
- Application launchers
- Utility tools
- Media controls
- Function keys

### GPU Configuration

For NVIDIA users, the `env.conf` file is pre-configured for dGPU mode. For Intel/AMD or hybrid graphics, comment out or modify the environment variables accordingly.

## Troubleshooting

### Theme not applying
- Check `.current-theme` file contains valid theme name
- Ensure theme file exists in `themes/` directory
- Run `hyprctl reload` or restart Hyprland

### Screen tearing (NVIDIA)
- Verify `env.conf` GPU settings are correct
- Ensure `WLR_DRM_NO_ATOMIC=1` is set
- Check NVIDIA drivers are properly installed

### Keybindings not working
- Check for conflicts in `hyprbinds.conf`
- Ensure required applications are installed
- Verify `$mainMod` is set to SUPER

### Performance issues
- Switch to minimal theme for better performance
- Reduce blur passes in decoration settings
- Disable animations if necessary
- Check system resources with `btop` (SUPER+F9)

## Contributing

Feel free to submit issues and pull requests. When contributing themes:
1. Follow existing theme file structure
2. Include theme metadata in JSON
3. Test thoroughly before submitting
4. Provide screenshots if possible

## License

This configuration is provided as-is for personal use. Feel free to modify and distribute.

## Author

Created and maintained by xie-git

---

*For more information about Hyprland, visit the [official documentation](https://wiki.hyprland.org/).*