# VirorScore — Windows build bootstrap

VirorScore is planned as a MuseScore Studio-derived notation application. This repository builds the upstream MuseScore application and packages it in a **custom VirorScore-branded Windows installer** with a matching uninstaller.

> Status: the installer shell, packaging workflow and plugin starter format are included. The actual score editor is still the upstream MuseScore application; VirorScore-specific in-app screens and native plugin-management UI are not yet integrated. The installer does not pretend otherwise.

## Build with GitHub Actions

1. Create an empty GitHub repository named `VirorScore`.
2. Upload every file in this ZIP to the repository root.
3. Open **Actions** and enable workflows if GitHub asks.
4. Run **Build VirorScore for Windows**.
5. Download `VirorScore-Windows-Installer` from the completed workflow's Artifacts.

The workflow checks out MuseScore source, builds it, and packages the installed application using the custom NSIS installer in `installer/virorscore.nsi`.

## Installer experience

- Custom dark VirorScore welcome and finish pages
- Custom install directory selection
- Start Menu shortcut and optional desktop shortcut
- Progress display and clean uninstall entry
- Branded uninstaller confirmation and completion pages
- Plugin folder preserved when upgrading; uninstall asks whether to retain user plugins

## Plugins

MuseScore Studio already supports QML plugins. The `plugins/` directory contains a starter example and `plugin-spec/PLUGIN_FORMAT.md` documents the proposed VirorScore package convention.

For the current upstream-based build, use MuseScore's built-in plugin workflow to load compatible `.qml` plugins. The planned `.vscore` package manager is not yet connected to the editor, so do not treat the example package as an installable binary extension yet.

## Licensing

MuseScore Studio is GPL-3.0-only. Keep its license notices and comply with GPL requirements when distributing modified builds. See `LICENSE-NOTICE.txt`.
