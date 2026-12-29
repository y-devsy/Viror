# VirorScore plugin format — proposal

## Current compatibility

The current application build is based on upstream MuseScore Studio. Its supported QML plugin system remains the actual extension mechanism in this build. A `.qml` plugin must follow the API of the exact MuseScore version being built.

## Proposed VirorScore package

Future VirorScore-native packages will use `.vscore` (ZIP container) with this layout:

```text
Example.vscore
  manifest.json
  plugin.qml
  assets/
```

Example manifest:

```json
{
  "format": 1,
  "id": "org.example.hello",
  "name": "Hello VirorScore",
  "version": "1.0.0",
  "minVirorScore": "0.1.0",
  "entry": "plugin.qml",
  "description": "Example extension manifest"
}
```

The future manager must validate archive paths, reject path traversal, validate the manifest, show permissions and compatibility, and allow enable/disable/remove. Packages should not be executed until the user explicitly enables them.

This package format is a design proposal, not an implemented installer/runtime yet.
