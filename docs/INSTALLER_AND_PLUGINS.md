# Installer and plugin behavior

## Installer

The Windows installer is built with NSIS and has a VirorScore-specific welcome, directory, progress and completion flow. The uninstaller has its own branded flow and asks whether to keep the user plugin directory.

The upstream executable is currently still named `MuseScore4.exe`; the shortcut label is VirorScore. A source-level product rebrand is a separate engineering task and must be tested rather than achieved by renaming the executable.

## Plugins

- Current: load MuseScore-compatible QML plugins through the upstream plugin system.
- Included: a minimal QML starter example.
- Planned: native VirorScore extension manager and `.vscore` package installation.

The planned manager is not represented as complete in this version.
