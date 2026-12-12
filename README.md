# Oskill

A parallel reading app built with Godot that shows **the original text and its translation side by side**. It is designed to make learning English easier by reading English texts together with their Turkish counterparts.

> Status: work in progress 🚧

## Features

- Main text (`main_text`) and translated text translation (`translated_text`) are shown side by side in two separate panels
- Text areas are read-only, so you can't edit the text by accident
- Translation is not built into the app. The two texts are supplied separately, so you can use any translation tool you like (e.g. Google Translate)
- Theme support (`Resources/Themes`)
- Export presets for desktop and Android (`export_presets.cfg`)

## Screenshots

<!-- Add screenshots of the app here -->
| Main screen | Parallel reading |
| ----------- | ---------------- |
| _coming soon_ | _coming soon_  |

## Requirements

- [Godot Engine](https://godotengine.org/download) 4.x (the project was developed with Godot 4.7)

## Installation and Running

```bash
git clone https://github.com/s3ozdemir/Oskill.git
cd Oskill
```

1. Open Godot and use **Import** to select the `project.godot` file in the folder.
2. Once the project is open, press `F5` to run it.

## Usage

1. Load the English text and its Turkish translation into the app.
2. The two texts are displayed side by side so you can compare them while reading.

> Tip: Translation tools may remove the blank lines between paragraphs. Make sure both texts have the same number of paragraphs so they line up.

## Project Structure

```
Oskill/
├── Resources/Themes/   # UI themes
├── Scenes/             # Godot scenes (.tscn)
├── Scripts/            # GDScript files
├── export_presets.cfg  # Export settings
├── icon.svg            # App icon
└── project.godot       # Godot project file
```

## Building (Export)

1. In Godot, open **Project → Export**.
2. Choose your target platform (Windows, Linux, Android, etc.) and install the required export templates.
3. Click **Export Project** to produce the build.

For Android, the Android SDK and JDK paths must be set in Godot's **Editor Settings**.

## Roadmap

- [ ] Paragraph-based alignment (matching paragraphs lined up across both panels)
- [ ] Synchronized scrolling between the two panels
- [ ] Offline translation support (English → Turkish)
- [ ] Remember recently opened files
- [ ] Font size and theme settings

## Contributing

Use the [Issues](https://github.com/s3ozdemir/Oskill/issues) page for bug reports and suggestions. Pull requests are welcome.

## License

No license has been chosen for this project yet. To add one, put a `LICENSE` file in the repo (e.g. MIT).
