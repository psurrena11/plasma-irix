import QtQuick
import org.kde.kirigami as Kirigami

Rectangle {
    id: root
    color: "#4c719e"
    property int stage: 0

    // Classic SGI IRIX 4Dwm Startup Dialog Window
    Rectangle {
        id: dialogFrame
        width: Math.min(parent.width * 0.48, 520)
        height: 310
        anchors.centerIn: parent
        color: "#c1c1c1"
        border.color: "#000000"
        border.width: 1

        // Outer 4Dwm 6px beveled frame
        Rectangle {
            anchors.fill: parent
            anchors.margins: 1
            color: "#a59f80"
            Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 2; color: "#dad7ca" }
            Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.bottom: parent.bottom; width: 2; color: "#dad7ca" }
            Rectangle { anchors.bottom: parent.bottom; anchors.left: parent.left; anchors.right: parent.right; height: 2; color: "#5b5746" }
            Rectangle { anchors.top: parent.top; anchors.right: parent.right; anchors.bottom: parent.bottom; width: 2; color: "#5b5746" }

            // Inner client box
            Rectangle {
                anchors.fill: parent
                anchors.margins: 6
                color: "#c1c1c1"
                border.color: "#000000"
                border.width: 1

                // 4Dwm Titlebar
                Rectangle {
                    id: titleBar
                    anchors.top: parent.top
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.margins: 1
                    height: 26
                    color: "#a59f80"

                    Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 2; color: "#dad7ca" }
                    Rectangle { anchors.bottom: parent.bottom; anchors.left: parent.left; anchors.right: parent.right; height: 2; color: "#5b5746" }
                    Rectangle { anchors.bottom: parent.bottom; anchors.left: parent.left; anchors.right: parent.right; height: 1; color: "#000000" }

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        text: "IRIX Interactive Desktop"
                        color: "#000000"
                        font.bold: true
                        font.italic: true
                        font.pixelSize: 13
                    }
                }

                // Content area
                Row {
                    anchors.top: titleBar.bottom
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.topMargin: 28
                    anchors.leftMargin: 28
                    anchors.rightMargin: 28
                    spacing: 24

                    // Sunken icon plate
                    Rectangle {
                        width: 112
                        height: 112
                        color: "#4c719e"
                        border.color: "#000000"
                        border.width: 1
                        Image {
                            anchors.centerIn: parent
                            width: 92
                            height: 92
                            source: "images/sgi_cube.svgz"
                            sourceSize.width: 92
                            sourceSize.height: 92
                        }
                    }

                    Column {
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 8
                        Text {
                            text: "Indigo Magic"
                            color: "#000000"
                            font.bold: true
                            font.italic: true
                            font.pixelSize: 26
                        }
                        Text {
                            text: "IRIX 6.5 Interactive Desktop (SGI Homage)"
                            color: "#000000"
                            font.pixelSize: 13
                            opacity: 0.85
                        }
                        Text {
                            text: "Starting KDE Plasma Workstation Session..."
                            color: "#000000"
                            font.pixelSize: 12
                            opacity: 0.72
                        }
                    }
                }

                // Classic SGI sunken segmented progress trough
                Rectangle {
                    id: progressTrack
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    anchors.margins: 28
                    height: 22
                    color: "#6f6f6f"
                    border.color: "#000000"
                    border.width: 1

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 2
                        color: "#c1c1c1"
                        Rectangle {
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            width: Math.max(parent.width * 0.14, parent.width * Math.min(1.0, root.stage / 6.0))
                            color: "#4c719e"
                            Behavior on width {
                                NumberAnimation { duration: 220; easing.type: Easing.OutQuad }
                            }
                        }
                    }
                }
            }
        }
    }
}
