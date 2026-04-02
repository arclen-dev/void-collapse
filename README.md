# VOID COLLAPSE — Plymouth Theme

A cinematic 4.5-second boot splash for Arch Linux.

## Animation Timeline

| Phase | Time | What Happens |
|-------|------|--------------|
| 1 | 0.0–0.3s | Black. Single white pixel pulses once. |
| 2 | 0.3–1.2s | Plasma orb erupts from center — 3 layered glows (outer/mid/core), slight wobble. |
| 3 | 1.2–1.8s | Orb violently collapses inward. Shockwave ring fires outward and fades. Brief blackout. |
| 4 | 1.8–3.2s | 12 particle streaks converge from all directions. They collide at center with a flash. Logo assembles and breathes. |
| 5 | 3.2–4.2s | Orbital arc of dots traces around the logo (progress indicator). |
| 6 | 4.2–4.5s | Logo and arc evaporate upward like heat haze. Black. Desktop loads. |

## Installation (Arch Linux)

```bash
# Make scripts executable
chmod +x install.sh uninstall.sh

# Install (requires sudo)
sudo ./install.sh
```

Plymouth will copy files, set the theme, and rebuild your initramfs automatically.

## Dependencies

- `plymouth` or `plymouth-git` (AUR)
- `mkinitcpio` (standard on Arch)
- `python-pillow` — only needed if you want to regenerate assets

## Testing Without Reboot

Requires `plymouth-x11` from AUR:

```bash
sudo plymouthd --no-daemon --debug
sudo plymouth --show-splash
sleep 5
sudo plymouth --quit
```

## Customizing the Logo

Replace `logo.png` with your own 200×200 RGBA PNG, then reinstall.

## File Structure

```
void-collapse/
├── void-collapse.plymouth   # Theme config
├── void-collapse.script     # Animation engine (Plymouth scripting language)
├── bg.png                   # Black background tile
├── dot.png                  # Phase 1 pulse dot
├── orb_outer.png            # Phase 2 outer plasma glow
├── orb_mid.png              # Phase 2 mid glow layer
├── orb_core.png             # Phase 2 bright core
├── shockwave.png            # Phase 3 blast ring
├── particle.png             # Phase 4 streak particle
├── logo.png                 # Phase 4+ center logo
├── flash.png                # Phase 4 impact flash
├── arc_dot.png              # Phase 5 orbital progress dot
├── evap.png                 # Phase 6 evaporation wisp
├── install.sh               # Installer
└── uninstall.sh             # Uninstaller
```

---

Built for ArcOS — github.com/arclen-dev/arcos
