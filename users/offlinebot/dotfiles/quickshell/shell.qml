import Quickshell
import QtQuick

import "./modules"

ShellRoot {
    id: root

    property color backgroundColor: Theme.bg
    property color borderColor: Theme.fg
    property color textColor: borderColor

    property int borderWidth: 1
    property int cornerRadius: 40

    property real backgroundOpacity: 0.65
    property int popupRadius: 14

    Time {
        textColor: root.textColor
    }

    Topbar {
        id: topbar
        backgroundColor: root.backgroundColor
        borderColor: root.borderColor
        textColor: root.textColor
    }

    Logout {
        backgroundColor: root.backgroundColor
        borderColor: root.borderColor
        textColor: root.textColor
        borderWidth: root.borderWidth
        cornerRadius: root.popupRadius
        backgroundOpacity: root.backgroundOpacity
    }

    Launcher {
        backgroundColor: root.backgroundColor
        borderColor: root.borderColor
        textColor: root.textColor
        borderWidth: root.borderWidth
        cornerRadius: root.popupRadius
        backgroundOpacity: root.backgroundOpacity
    }

    Overview {
        backgroundColor: root.backgroundColor
        borderColor: root.borderColor
        textColor: root.textColor
    }

    WorkspaceLabel {
        topbar: topbar
    }

    ScriptLauncher {
        backgroundColor: root.backgroundColor
        borderColor: root.borderColor
        textColor: root.textColor
        borderWidth: root.borderWidth
        cornerRadius: root.popupRadius
        backgroundOpacity: root.backgroundOpacity
    }

}
