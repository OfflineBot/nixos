pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

// Single source for the accent color. Reads ~/.config/theme/accent (first
// line = hex), the same file hyprland and neovim read, and updates live when
// the `accent` script cycles it. An accent the active scheme does not offer
// (left over from another scheme) falls back to the scheme's default.
Singleton {
    id: root

    property string fileHex: ""
    readonly property color color: Theme.accents.indexOf(fileHex) >= 0 ? "#" + fileHex : Theme.accent

    function parse(s) {
        const t = (s || "").split("\n")[0].trim().replace(/[^0-9a-fA-F]/g, "").toLowerCase()
        if (t.length >= 6)
            root.fileHex = t.substring(0, 6)
    }

    FileView {
        id: file
        path: Quickshell.env("HOME") + "/.config/theme/accent"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: root.parse(text())
        // the file only exists once `accent` ran; a missing file can't be
        // watched, so poll until it shows up.
        onLoadFailed: retry.start()
    }

    Timer {
        id: retry
        interval: 2000
        onTriggered: file.reload()
    }
}
