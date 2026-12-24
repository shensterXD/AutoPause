# AutoPause

**Automatic media pausing and resuming for Windows 11.**

AutoPause is a lightweight AutoHotkey v2 script that automatically coordinates supported Windows media sessions.

When a new media source starts playing, AutoPause attempts to pause previously playing media. When you manually pause the active source, it attempts to resume the previously paused source.

## Features

- Automatic media pausing
- Automatic media resuming
- Global media keyboard shortcuts
- Volume controls
- Lightweight AutoHotkey v2 implementation

## Requirements

- Windows 11
- AutoHotkey v2.0
- Media.ahk by Descolada

## Installation

1. Install AutoHotkey v2.
2. Download the project files.
3. Keep `autopause.ahk` and `Media.ahk` in the same folder.
4. Run `autopause.ahk`.

## Keyboard Shortcuts

| Shortcut | Function |
|---|---|
| Ctrl + Alt + Space | Play / Pause |
| Ctrl + Alt + Right | Next track |
| Ctrl + Alt + Left | Previous track |
| Ctrl + Alt + Up | Volume up |
| Ctrl + Alt + Down | Volume down |
| Ctrl + Alt + M | Mute / Unmute |
| Ctrl + Alt + Q | Exit script |

## How It Works

AutoPause monitors supported Windows media sessions and attempts to pause older playing sessions when a new source starts.

It also attempts to resume previously paused media when the active source is manually paused.

## Compatibility

AutoPause relies on Windows media sessions exposed through the Media.ahk library.

Not all applications expose compatible media sessions. Compatibility may vary between applications and versions.

**Project status:** Experimental.

## Dependencies and Credits

This project uses [Media.ahk](https://github.com/Descolada/AHK-v2-libraries) by Descolada.

The library is distributed under the MIT License. See the original project for its license and attribution requirements.

## Feedback

Bug reports, compatibility reports and suggestions are welcome through GitHub Issues.

## License

See the repository's LICENSE file for the license of AutoPause. Third-party components retain their respective licenses.

## Acknowledgements

- **Development assistance:** ChatGPT (OpenAI) was used to assist with code development, debugging, and documentation.
- **Testing and project direction:** The project was tested, refined, and maintained by [Your GitHub Username].
- **Media library:** Uses Media.ahk by [Descolada](https://github.com/Descolada/AHK-v2-libraries).
