import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

Scope {
    id: root

    // EMERALD & DEEP FOREST PALETTE
    property color backgroundColor: "#CC080F0C"
    property color glassColor: "#E6101D18"

    property color buttonColor: "#FF192923"
    property color buttonHoverColor: "#FF087F5B"

    property color accentColor: "#FF39FFB0"
    property color borderColor: "#664B8068"

    property color textColor: "#FFF2FFF8"
    property color selectedTextColor: "#FFFFFFFF"

    property list<LogoutButton> buttons
    property int selectedIndex: 0

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: w

            required property var modelData
            screen: modelData

            anchors {
                top: true
                bottom: true
                left: true
                right: true
            }

            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

            color: "transparent"

            Item {
                id: content

                anchors.fill: parent
                focus: true

                Component.onCompleted: forceActiveFocus()

                Keys.onPressed: event => {
                    let count = root.buttons.length

                    if (event.key === Qt.Key_Escape) {
                        Qt.quit()
                        event.accepted = true
                        return
                    }

                    if (count === 0)
                        return

                    let index = root.selectedIndex

                    if (event.key === Qt.Key_Right)
                        root.selectedIndex = (index + 1) % count

                    else if (event.key === Qt.Key_Left)
                        root.selectedIndex = (index - 1 + count) % count

                    else if (event.key === Qt.Key_Down)
                        root.selectedIndex = (index + 3) % count

                    else if (event.key === Qt.Key_Up)
                        root.selectedIndex = (index - 3 + count) % count

                    else if (
                        event.key === Qt.Key_Return ||
                        event.key === Qt.Key_Enter ||
                        event.key === Qt.Key_Space
                    )
                        root.buttons[root.selectedIndex].exec()

                    else
                        return

                    event.accepted = true
                }

                Rectangle {
                    anchors.fill: parent
                    color: root.backgroundColor

                    MouseArea {
                        anchors.fill: parent
                        z: 0

                        onClicked: Qt.quit()
                    }

                    Rectangle {
                        id: glassCard

                        anchors.centerIn: parent

                        width: Math.min(parent.width * 0.85, 1400)
                        height: Math.min(parent.height * 0.82, 900)

                        radius: 32
                        color: root.glassColor

                        border.color: "#554B8068"
                        border.width: 1

                        z: 1

                        GridLayout {
                            id: grid

                            anchors.fill: parent
                            anchors.margins: 42

                            columns: 3
                            columnSpacing: 22
                            rowSpacing: 22

                            Repeater {
                                model: root.buttons

                                delegate: Rectangle {
                                    id: button

                                    required property int index
                                    required property LogoutButton modelData

                                    Layout.fillWidth: true
                                    Layout.fillHeight: true

                                    radius: 20

                                    property bool selected:
                                        root.selectedIndex === index

                                    color: selected
                                           ? root.buttonHoverColor
                                           : root.buttonColor

                                    border.color: selected
                                                  ? root.accentColor
                                                  : root.borderColor

                                    border.width: selected ? 2 : 1

                                    scale: selected ? 1.045 : 1.0

                                    Behavior on color {
                                        ColorAnimation {
                                            duration: 220
                                            easing.type: Easing.OutCubic
                                        }
                                    }

                                    Behavior on border.color {
                                        ColorAnimation {
                                            duration: 220
                                            easing.type: Easing.OutCubic
                                        }
                                    }

                                    Behavior on border.width {
                                        NumberAnimation {
                                            duration: 220
                                            easing.type: Easing.OutCubic
                                        }
                                    }

                                    Behavior on scale {
                                        NumberAnimation {
                                            duration: 220
                                            easing.type: Easing.OutCubic
                                        }
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        hoverEnabled: true

                                        onEntered: {
                                            root.selectedIndex = button.index
                                        }

                                        onClicked: {
                                            root.selectedIndex = button.index
                                            button.modelData.exec()
                                        }
                                    }

                                    Column {
                                        anchors.centerIn: parent
                                        spacing: 24

                                        Image {
                                            anchors.horizontalCenter: parent.horizontalCenter

                                            source: Qt.resolvedUrl(
                                                "icons/" + button.modelData.icon + ".png"
                                            )

                                            width: 88
                                            height: 88

                                            fillMode: Image.PreserveAspectFit
                                            smooth: true
                                            opacity: 1.0
                                        }

                                        Text {
                                            anchors.horizontalCenter: parent.horizontalCenter

                                            text: button.modelData.text

                                            font.pointSize: 22
                                            font.bold: button.selected

                                            color: button.selected
                                                   ? root.selectedTextColor
                                                   : root.textColor

                                            Behavior on color {
                                                ColorAnimation {
                                                    duration: 220
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            BackgroundEffect.blurRegion: Region {
                item: glassCard
            }
        }
    }
}