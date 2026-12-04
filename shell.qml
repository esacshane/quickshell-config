import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import QtQuick.Layouts

Scope {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            required property var modelData
            screen: modelData

            anchors { top: true; left: true; right: true; }
	    margins {
		left: 20
		right: 20
		top: 8
	    }
		
            implicitHeight: 32
            color: "#1a1b26"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 10
                anchors.rightMargin: 10
                spacing: 12

                // Launcher
                Text {
//                    text: "󰀻"
  		    text: "\uf30a"
                    color: "#c0caf5"
		    font.family: "Maple Mono NF"
                    font.pixelSize: 16
                    MouseArea {
                        anchors.fill: parent
                        onClicked: launcherProc.running = true
                    }
                }

                // Workspaces
                Row {
                    spacing: 6
                    Repeater {
                        model: Hyprland.workspaces
                        delegate: Rectangle {
                            required property var modelData
                            width: modelData.focused ? 28 : 22
                            height: 22
                            radius: 6
                            color: modelData.focused ? "#7aa2f7" : "#24283b"

                            Text {
                                anchors.centerIn: parent
                                text: modelData.id
                                color: modelData.focused ? "#1a1b26" : "#c0caf5"
                                font.pixelSize: 11
                                font.bold: modelData.focused
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: Hyprland.dispatch("workspace " + modelData.id)
                            }
                        }
                    }
                }

                Item { Layout.fillWidth: true }

                // Clock
                Text {
                    text: Qt.formatDateTime(clock.date, "HH:mm:ss")
                    color: "#c0caf5"
                    font.pixelSize: 13
                    font.bold: true
                }
            }
        }
    }

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    Process {
        id: launcherProc
        command: ["rofi", "-show", "drun"]
    }
}
