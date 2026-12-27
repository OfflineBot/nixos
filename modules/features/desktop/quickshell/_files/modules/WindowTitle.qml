import Quickshell
import Quickshell.Wayland
import QtQuick

// title of the focused window, cut to maxChars with "..". only the bar on
// the screen that window is on shows it.
Text {
    id: root

    property var screen
    property int maxChars: 50
    property color textColor: Theme.fg

    readonly property var toplevel: ToplevelManager.activeToplevel
    readonly property bool onThisScreen: {
        if (!toplevel || !toplevel.activated)
            return false
        const s = toplevel.screens
        if (!s || s.length === 0)
            return true
        for (let i = 0; i < s.length; i++)
            if (s[i] && screen && s[i].name === screen.name)
                return true
        return false
    }
    readonly property string full: onThisScreen ? (toplevel.title || toplevel.appId || "") : ""

    text: full.length > maxChars ? full.slice(0, maxChars - 2).trimEnd() + ".." : full
    visible: text.length > 0
    color: textColor
    opacity: 0.8
    font.family: "FiraCode Nerd Font Mono"
    font.pixelSize: 13
}
