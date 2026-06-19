# ii-eve Bar Extras

Extra bar widgets for the [ii-eve](https://github.com/djOB2EOTWQW1/ii-eve) Hyprland shell, packaged as an extension. These were previously built into the shell and are now provided here via the `barComponents` contribution point.

## Widgets

| Identifier | Title | Notes |
|---|---|---|
| `sports` | Sports | Match scoreboard widget |
| `power` | Power | Power menu button |
| `bluetooth_devices` | Bluetooth devices | Bluetooth status + devices popup |
| `keyboard_layout` | Keyboard layout | Active keyboard layout indicator |

Each widget automatically follows the existing bar style settings (`Config.options.bar.styles.*`): the expressive variant is loaded when the corresponding style is set to `"expressive"`, otherwise the normal variant is used. Vertical-bar layouts are handled via the dedicated vertical components.

## Install

Open the Extensions settings page, reveal the path/URL input, and either:

- paste the absolute path to this directory (local install), or
- paste the repository URL to clone it.

Enable the extension; the widgets then appear in the bar component picker.

## License

GPL-3.0 — derived from the GPL-3.0 licensed ii-eve / dots-hyprland code.
