pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

// Colours of the active scheme. ~/.config/quickshell/theme.json is a symlink
// to cat_mocha.json / mellow.json next to it. quickshell doesn't notice the
// link being swapped: restart it after a switch (switch-theme.sh does).
Singleton {
    id: root

    property string name: "mellow"

    // mellow, used until theme.json is read
    property color bg: "#161617"
    property color mantle: "#19191a"
    property color surface0: "#2e2e31"
    property color surface1: "#3e3e43"
    property color muted: "#878694"
    property color fg: "#c9c7cd"

    // default accent, and every accent the `accent` script may pick in this
    // scheme (lowercase hex without #)
    property color accent: "#ea83a5"
    property var accents: ["ea83a5", "e29eca", "f5a191", "e6b99d", "90b99f", "aca1cf", "c1c0d4"]

    property color warn: "#e6b99d"     // network warnings
    property color info: "#aca1cf"     // reboot tile
    property color scratch: "#f5a191"  // scratchpad workspace chip

    function apply(text) {
        let j
        try {
            j = JSON.parse(text)
        } catch (e) {
            console.warn("Theme: cannot parse theme.json:", e)
            return
        }
        for (const key in j) {
            if (key in root)
                root[key] = j[key]
        }
    }

    FileView {
        id: file
        path: Quickshell.env("HOME") + "/.config/quickshell/theme.json"
        blockLoading: true
        watchChanges: true
        onFileChanged: reload()
        onLoaded: root.apply(text())
    }
}
