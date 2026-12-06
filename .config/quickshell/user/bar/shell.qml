import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower

PanelWindow {
    id: bar

    anchors {
        top: true
        left: true
        right: true
    }

    implicitHeight: 44
    color: "transparent"

    Process {
        id: wlogoutProcess
        command: ["qs", "-c", "diablo/wlogout"]
    }

    // LEFT SECTION
    RowLayout {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 20

        spacing: 16

        // Linux / CPU
    }

    // RIGHT SECTION
    RowLayout {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.rightMargin: 22

        spacing: 25

           
        // NOTIFICATION BUTTON
        Item {
            Layout.preferredWidth: 30
            Layout.preferredHeight: 36
        
            Text {
                anchors.centerIn: parent
        
                text: "󰂚"
                font.pixelSize: 20
                color: "#ffffff"
            }
        
            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
        
                onClicked: {
                    Quickshell.execDetached(["swaync-client", "-t"])
                }
            }
        }
   
        // BATTERY
        Text {
            text: "󰁹 " +
                  Math.round(UPower.displayDevice.percentage * 100) + "%"

            font.pixelSize: 16
            color: "#ffffff"

            Layout.alignment: Qt.AlignVCenter
        }

        // CLOCK
        Text {
            text: Qt.formatDateTime(clock.date, "hh:mm")

            font.pixelSize: 17
            color: "#ffffff"

            Layout.alignment: Qt.AlignVCenter
        }

        // POWER BUTTON
        Item {
            Layout.preferredWidth: 36
            Layout.preferredHeight: 36

            Text {
                anchors.centerIn: parent

                text: "󰐥"
                font.pixelSize: 25
                color: "#ff5555"
            }

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor

                onClicked: wlogoutProcess.startDetached()
            }
        }
    }

    // CENTER SECTION
    RowLayout {
        anchors.centerIn: parent
        spacing: 12

        // Workspaces
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
