import Quickshell
import QtQuick
import QtQuick.Layouts

import "../../services"

Scope {
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: root

            required property var modelData

            screen: modelData

            anchors {
                top: true
            }

            margins.top: 10

            implicitWidth: 460
            implicitHeight: 124

            color: "transparent"
            exclusionMode: ExclusionMode.Ignore

            mask: Region {
                item: island
            }

            Rectangle {
                id: island

                readonly property bool expanded: hover.hovered

                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter

                width: expanded ? 460 : 120
                height: expanded ? 124 : 32
                radius: expanded ? 22 : 16

                color: "#111113"
                clip: true

                Behavior on width {
                    NumberAnimation {
                        duration: 250
                        easing.type: Easing.OutCubic
                    }
                }

                Behavior on height {
                    NumberAnimation {
                        duration: 250
                        easing.type: Easing.OutCubic
                    }
                }

                Behavior on radius {
                    NumberAnimation {
                        duration: 250
                        easing.type: Easing.OutCubic
                    }
                }

                HoverHandler {
                    id: hover
                }

                // Collapsed content
                RowLayout {
                    anchors.centerIn: parent
                    spacing: 10

                    opacity: island.expanded ? 0 : 1
                    visible: opacity > 0

                    Behavior on opacity {
                        NumberAnimation {
                            duration: 120
                        }
                    }

                    Text {
                        text: Qt.formatTime(clock.date, "h:mm AP")
                        color: "#eeeeee"
                        font.pixelSize: 12
                        font.weight: Font.Medium
                    }

                    Rectangle {
                        visible: Media.playing

                        width: 6
                        height: 6
                        radius: 3

                        color: "#a6e3a1"
                    }
                }

                // Expanded content
                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 18

                    spacing: 16

                    opacity: island.expanded ? 1 : 0
                    visible: opacity > 0
                    enabled: island.expanded

                    Behavior on opacity {
                        NumberAnimation {
                            duration: 180
                        }
                    }

                    // Clock and date
                    ColumnLayout {
                        Layout.fillWidth: true

                        spacing: 4

                        Text {
                            text: Qt.formatTime(clock.date, "h:mm AP")
                            color: "#eeeeee"

                            font.pixelSize: 28
                            font.weight: Font.DemiBold
                        }

                        Text {
                            text: Qt.formatDate(
                                clock.date,
                                "dddd, MMMM d"
                            )

                            color: "#a1a1aa"
                            font.pixelSize: 12
                        }
                    }

                    // Separator
                    Rectangle {
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1

                        color: "#303036"
                    }

                    // Music information
                    RowLayout {
                        Layout.preferredWidth: 220

                        spacing: 12

                        Rectangle {
                            Layout.preferredWidth: 64
                            Layout.preferredHeight: 64

                            radius: 8
                            color: "#252529"

                            Image {
                                anchors.fill: parent

                                source: Media.artwork
                                fillMode: Image.PreserveAspectCrop
                                asynchronous: true
                            }

                            Text {
                                anchors.centerIn: parent

                                visible: Media.artwork === ""
                                text: "♫"
                                color: "#a1a1aa"
                                font.pixelSize: 24
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true

                            spacing: 4

                            Text {
                                Layout.fillWidth: true

                                text: Media.title
                                color: "#eeeeee"

                                font.pixelSize: 13
                                font.weight: Font.DemiBold

                                elide: Text.ElideRight
                            }

                            Text {
                                Layout.fillWidth: true

                                text: Media.artist
                                color: "#a1a1aa"
                                font.pixelSize: 11

                                elide: Text.ElideRight
                            }

                            RowLayout {
                                spacing: 16

                                MediaButton {
                                    symbol: "⏮"
                                    actionEnabled:
                                        Media.player?.canGoPrevious ?? false

                                    onClicked: Media.previous()
                                }

                                MediaButton {
                                    symbol: Media.playing ? "⏸" : "▶"
                                    actionEnabled:
                                        Media.player?.canTogglePlaying ?? false

                                    onClicked: Media.togglePlaying()
                                }

                                MediaButton {
                                    symbol: "⏭"
                                    actionEnabled:
                                        Media.player?.canGoNext ?? false

                                    onClicked: Media.next()
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    component MediaButton: Text {
        id: button

        property string symbol
        property bool actionEnabled: true

        signal clicked()

        text: symbol
        font.pixelSize: 18

        color: !actionEnabled ? "#555555"
            : mouse.containsMouse ? "#ffffff"
            : "#a1a1aa"

        MouseArea {
            id: mouse

            anchors.fill: parent
            hoverEnabled: true
            enabled: button.actionEnabled
            cursorShape: Qt.PointingHandCursor

            onClicked: button.clicked()
        }
    }
}
