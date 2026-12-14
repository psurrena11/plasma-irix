import QtQuick
import org.kde.kirigami as Kirigami

Rectangle {
    id: root
    color: "#253852"
    property int stage: 0

    // Classic SGI IRIX 4Dwm Startup Dialog Window
    Rectangle {
        id: dialogFrame
        width: Math.min(parent.width * 0.48, 520)
        height: 310
        anchors.centerIn: parent
        color: "#2e343d"
        border.color: "#000000"
        border.width: 1

        // Outer 4Dwm 6px beveled frame
        Rectangle {
            anchors.fill: parent
            anchors.margins: 1
            color: "#4c719e"
            Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 2; color: "#84a8d2" }
            Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.bottom: parent.bottom; width: 2; color: "#84a8d2" }
            Rectangle { anchors.bottom: parent.bottom; anchors.left: parent.left; anchors.right: parent.right; height: 2; color: "#273e5a" }
            Rectangle { anchors.top: parent.top; anchors.right: parent.right; anchors.bottom: parent.bottom; width: 2; color: "#273e5a" }

            // Inner client box
            Rectangle {
                anchors.fill: parent
                anchors.margins: 6
                color: "#2e343d"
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
                    color: "#4c719e"

                    Rectangle { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; height: 2; color: "#84a8d2" }
                    Rectangle { anchors.bottom: parent.bottom; anchors.left: parent.left; anchors.right: parent.right; height: 2; color: "#273e5a" }
                    Rectangle { anchors.bottom: parent.bottom; anchors.left: parent.left; anchors.right: parent.right; height: 1; color: "#000000" }

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 10
                        text: "IRIX Interactive Desktop"
                        color: "#f4f6f8"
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
                        color: "#253852"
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
                            color: "#e4e8ee"
                            font.bold: true
                            font.italic: true
                            font.pixelSize: 26
                        }
                        Text {
                            text: "Gotham Workstation Theme (SGI IRIX Homage)"
                            color: "#e4e8ee"
                            font.pixelSize: 13
                            opacity: 0.85
                        }
                        Text {
                            text: "Starting KDE Plasma Workstation Session..."
                            color: "#e4e8ee"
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
                    color: "#15181e"
                    border.color: "#000000"
                    border.width: 1

                    Rectangle {
                        anchors.fill: parent
                        anchors.margins: 2
                        color: "#2e343d"
                        Rectangle {
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            width: Math.max(parent.width * 0.14, parent.width * Math.min(1.0, root.stage / 6.0))
                            color: "#729c9c"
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
