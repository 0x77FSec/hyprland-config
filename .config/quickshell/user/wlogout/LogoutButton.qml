import QtQuick
import Quickshell.Io

QtObject {
    id: button

    required property string command
    required property string text
    required property string icon

    readonly property var process: Process {
        command: ["sh", "-c", button.command]
    }

    function exec() {
        if (command.trim().length === 0)
            return

        process.startDetached()
        Qt.quit()
    }
}