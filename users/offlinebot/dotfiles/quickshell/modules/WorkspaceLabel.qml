import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick

// A name per workspace, shown at the top left of each screen: below the bar,
// above the windows, clicks go through it. Workspaces without a name show
// nothing.
//   Mod+A        name the current workspace: type, Enter saves, Esc (or
//                Mod+A again) cancels, an empty name removes it
//   Mod+Shift+A  show/hide
//   Mod+Alt+A    view: the current workspace's name, or all names of that
//                monitor stacked as "number: name" (current one marked)
// The labels sit below the bar and move up when it is hidden (Mod+B).
// Each monitor shows its own block of workspaces (hypr config/workspaces.lua,
// Ws.qml). Names are kept per workspace id in
// ~/.local/state/quickshell-workspace-names.json, per machine.
Scope {
    id: root

    // the Topbar scope: its height and which screens it is hidden on
    property var topbar: null
    property int gap: 8

    property var names: ({})        // workspace id (string) -> name
    property bool shown: true
    property string view: "current" // current | all
    property string editingOn: ""   // screen name while the input is open

    function save() {
        file.setText(JSON.stringify({ shown: root.shown, view: root.view, names: root.names }, null, 2) + "\n")
    }

    function setName(id, name) {
        const next = Object.assign({}, root.names)
        name = name.trim()
        if (name.length)
            next[String(id)] = name
        else
            delete next[String(id)]
        root.names = next
        if (name.length)
            root.shown = true
        root.save()
    }

    function toggle() {
        root.shown = !root.shown
        root.save()
    }

    function switchView() {
        root.view = root.view === "all" ? "current" : "all"
        root.shown = true
        root.save()
    }

    function edit() {
        if (root.editingOn !== "") {
            root.editingOn = ""
            return
        }
        const m = Hyprland.focusedMonitor
        root.editingOn = m ? m.name : ""
    }

    IpcHandler {
        target: "wslabel"
        function edit()   { root.edit() }
        function toggle() { root.toggle() }
        function view()   { root.switchView() }
    }

    FileView {
        id: file
        path: Quickshell.env("HOME") + "/.local/state/quickshell-workspace-names.json"
        blockLoading: true
        printErrors: false
        onLoaded: {
            try {
                const j = JSON.parse(text())
                root.names = j.names || {}
                root.shown = j.shown ?? true
                root.view = j.view === "all" ? "all" : "current"
            } catch (e) {
                console.warn("WorkspaceLabel: cannot parse", path, e)
            }
        }
    }

    // one label; the current workspace gets the accent
    component Chip: Rectangle {
        property string label
        property bool current: true

        width: chipText.implicitWidth + 22
        height: 26
        radius: 8
        color: Qt.rgba(Theme.bg.r, Theme.bg.g, Theme.bg.b, 0.82)
        border.width: 1
        border.color: current ? Accent.color : Qt.rgba(Theme.fg.r, Theme.fg.g, Theme.fg.b, 0.22)

        Text {
            id: chipText
            anchors.centerIn: parent
            text: parent.label
            color: parent.current ? Accent.color : Theme.fg
            font.family: "FiraCode Nerd Font Mono"
            font.pixelSize: 13
        }
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: win
            required property var modelData
            screen: modelData

            readonly property var monitor: Hyprland.monitorFor(modelData)
            readonly property int wsId: monitor && monitor.activeWorkspace ? monitor.activeWorkspace.id : 0
            readonly property string label: root.names[String(wsId)] ?? ""
            readonly property bool editing: root.editingOn === modelData.name
            readonly property int barSpace: root.topbar && (root.topbar.shownScreens[modelData.name] ?? true)
                ? root.topbar.barHeight : 0
            // the workspace being named, fixed when the input opens
            property int editId: 0

            // the named workspaces in this monitor's block, in order
            readonly property var entries: {
                if (wsId < 1)
                    return []
                const base = Ws.baseOf(wsId)
                const out = []
                for (const k in root.names) {
                    const id = parseInt(k)
                    if (Ws.baseOf(id) === base)
                        out.push({ id: id, name: root.names[k] })
                }
                return out.sort((a, b) => a.id - b.id)
            }
            readonly property var chipModel: root.view === "all"
                ? entries
                : (label.length ? [{ id: wsId, name: label }] : [])

            visible: editing || (root.shown && chipModel.length > 0)
            color: "transparent"
            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.namespace: "quickshell-wslabel"
            WlrLayershell.keyboardFocus: editing ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

            anchors.top: true
            anchors.left: true
            margins.top: barSpace + root.gap
            margins.left: root.gap

            implicitWidth: editing ? inputBox.width : Math.max(1, chips.implicitWidth)
            implicitHeight: editing ? inputBox.height : Math.max(1, chips.implicitHeight)

            // pointer input passes through to the window below
            mask: Region {}

            onEditingChanged: {
                if (!editing)
                    return
                editId = wsId
                input.text = label
                Qt.callLater(() => {
                    input.forceActiveFocus()
                    input.selectAll()
                })
            }

            Column {
                id: chips
                visible: !win.editing
                spacing: 6

                Repeater {
                    model: win.chipModel

                    Chip {
                        required property var modelData
                        current: modelData.id === win.wsId
                        label: root.view === "all"
                            ? Ws.display(modelData.id) + ": " + modelData.name
                            : modelData.name
                    }
                }
            }

            Rectangle {
                id: inputBox
                visible: win.editing
                width: Math.max(input.contentWidth, 140) + 22
                height: 26
                radius: 8
                color: Qt.rgba(Theme.bg.r, Theme.bg.g, Theme.bg.b, 0.82)
                border.width: 1
                border.color: Accent.color

                TextInput {
                    id: input
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.leftMargin: 11
                    anchors.rightMargin: 11
                    anchors.verticalCenter: parent.verticalCenter
                    color: Theme.fg
                    selectionColor: Accent.color
                    selectedTextColor: Theme.bg
                    font.family: "FiraCode Nerd Font Mono"
                    font.pixelSize: 13
                    clip: true

                    onAccepted: {
                        root.setName(win.editId, text)
                        root.editingOn = ""
                    }
                    Keys.onEscapePressed: root.editingOn = ""

                    Text {
                        visible: !input.text.length
                        anchors.verticalCenter: parent.verticalCenter
                        text: "name workspace " + Ws.display(win.editId)
                        color: Theme.muted
                        font: input.font
                    }
                }
            }
        }
    }
}
