# Emoji Keyboard

Emoji Keyboard is a native Cinnamon panel applet for finding and entering
emoji without opening a separate application. Clicking its symbolic smiley
icon opens a theme-aware popup anchored to the panel.

## Features

- Bundled, searchable catalog of 3,944 Emoji 17 entries
- Eight-column, scrollable grid with Android-style category ordering
- Recent emoji history stored through Cinnamon's settings API
- Clipboard copy and automatic insertion into the previously focused
  application
- Native Cinnamon popup behavior, including outside-click dismissal
- Theme-aware symbolic icons and automatic panel-zone icon sizing
- No network access or background service

The categories are Recent, Smileys & Emotions, People, Animals & Nature, Food
& Drink, Travel & Places, Activities & Events, Objects, Symbols, and Flags.

## Requirements

- The Cinnamon desktop
- An emoji-capable system font, such as Noto Color Emoji

The applet has been tested with Cinnamon 6.6.9 on Linux Mint using an X11
session. Automatic insertion uses Cinnamon's virtual keyboard; regardless of
session support, selecting an emoji still copies it to the clipboard.

## Installation

After the applet is published in Cinnamon Spices:

1. Open **System Settings → Applets**.
2. Select the **Download** tab and install **Emoji Keyboard**.
3. Return to **Manage**, select the applet, and add it to a panel.

To install this checkout directly, run:

```sh
./install.sh
```

The script copies the applet to
`~/.local/share/cinnamon/applets/emoji-keyboard@rubberband75`. Add it from
**System Settings → Applets** afterward. Running it again replaces the
previously installed applet files so obsolete development assets do not remain.

## Usage

1. Click the smiley icon in the panel.
2. Browse a category or type into the search field.
3. Click an emoji.

The selected emoji is copied to both the regular and primary clipboards. The
popup then closes and sends `Shift+Insert` through Cinnamon's virtual keyboard
so the emoji is inserted into the application that previously had focus.

The emoji and category sizes follow the panel zone's **Colored icon size**
setting. The applet's panel icon follows the zone's symbolic icon size.

## Privacy

Emoji Keyboard performs no network requests and launches no external
processes. Its only persistent data is the per-instance recent-emoji list
managed by Cinnamon's settings API.

## Development and Cinnamon Spices submission

This directory already uses the layout required by the
[`linuxmint/cinnamon-spices-applets`](https://github.com/linuxmint/cinnamon-spices-applets)
repository:

```text
emoji-keyboard@rubberband75/
├── info.json
├── README.md
├── screenshot.png
└── files/
    └── emoji-keyboard@rubberband75/
        ├── metadata.json
        ├── applet.js
        └── icon.png
```

For an upstream submission, place this entire directory at the root of a fork
of `linuxmint/cinnamon-spices-applets`, then run:

```sh
./validate-spice emoji-keyboard@rubberband75
```

New applets are submitted through one-app-per-pull-request. Cinnamon's required
commit and pull-request title format is:

```text
emoji-keyboard@rubberband75: short description of the change
```

## License

The applet code is licensed under GPL-2.0-or-later.

Emoji names, ordering, and search annotations are derived from
[Unicode Emoji 17 and CLDR data](https://www.unicode.org/emoji/), provided
under the [Unicode License](https://www.unicode.org/license.txt). Emoji artwork
is supplied by the user's system font and is not bundled with this applet.
