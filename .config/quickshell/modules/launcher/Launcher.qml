import Quickshell
import Quickshell.Io
import Quickshell.Wayland

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

PanelWindow {
    id: root

    visible: false

    implicitWidth: 560
    implicitHeight: 420

    color: "transparent"
    exclusionMode: ExclusionMode.Ignore

    WlrLayershell.namespace: "quickshell-launcher"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    readonly property var applications: {
        const query = search.text.toLowerCase().trim();

        return DesktopEntries.applications.values
            .filter(app => {
            return app.name.toLowerCase().includes(query)
                || (app.genericName || "").toLowerCase().includes(query)
                || (app.comment || "").toLowerCase().includes(query);
        })
            .sort((a, b) => a.name.localeCompare(b.name));
    }

    // Launcher functions

    function open(): void {
        search.clear();
        results.currentIndex = applications.length > 0 ? 0 : -1;

        root.visible = true;
        search.forceActiveFocus();
    }

    function close(): void {
        root.visible = false;
    }

    function toggle(): void {
        if (root.visible)
            root.close();
        else
            root.open();
    }

    function launch(app): void {
        if (!app)
            return;

        app.execute();
        root.close();
    }

    function resolveIcon(icon: string): string {
        const fallback = "application-x-executable";

        if (!icon || icon.length === 0)
            return Quickshell.iconPath(fallback);

        // Absolute file path
        if (icon.startsWith("/"))
            return "file://" + icon;

        // Existing file URL
        if (icon.startsWith("file://"))
            return icon;

        // System icon theme
        return Quickshell.iconPath(icon, fallback);
    }

    // IPC

    IpcHandler {
        target: "launcher"

        function open(): void {
            root.open();
        }

        function close(): void {
            root.close();
        }

        function toggle(): void {
            root.toggle();
        }
    }

    // Launcher window

    Rectangle {
        anchors.fill: parent

        radius: 20
        color: "#111113"

        border.width: 1
        border.color: "#303036"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16

            spacing: 12

            // Search field

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 48

                radius: 10
                color: "#232327"

                TextField {
                    id: search

                    anchors.fill: parent
                    anchors.leftMargin: 14
                    anchors.rightMargin: 14

                    placeholderText: "Search applications..."
                    placeholderTextColor: "#71717a"

                    color: "#eeeeee"
                    font.pixelSize: 16

                    background: Item {}

                    selectByMouse: true
                    focus: true

                    onTextChanged: {
                        results.currentIndex =
                                root.applications.length > 0 ? 0 : -1;
                    }

                    Keys.onEscapePressed: root.close()

                    Keys.onDownPressed: {
                        if (results.currentIndex < results.count - 1)
                            results.currentIndex++;
                    }

                    Keys.onUpPressed: {
                        if (results.currentIndex > 0)
                            results.currentIndex--;
                    }

                    onAccepted: {
                        root.launch(
                            root.applications[results.currentIndex]
                        );
                    }
                }
            }

            // Results header

            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "Applications"
                    color: "#a1a1aa"
                    font.pixelSize: 12
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: results.count + " results"
                    color: "#71717a"
                    font.pixelSize: 11
                }
            }

            // Application results

            ListView {
                id: results

                Layout.fillWidth: true
                Layout.fillHeight: true

                model: root.applications

                currentIndex: 0
                spacing: 4
                clip: true

                boundsBehavior: Flickable.StopAtBounds

                onCurrentIndexChanged: {
                    if (currentIndex >= 0)
                        positionViewAtIndex(
                            currentIndex,
                            ListView.Contain
                        );
                }

                delegate: Rectangle {
                    id: entry

                    required property var modelData
                    required property int index

                    width: results.width
                    height: 52

                    radius: 10

                    color: ListView.isCurrentItem
                        ? "#29292f"
                        : "transparent"

                    Behavior on color {
                        ColorAnimation {
                            duration: 100
                        }
                    }

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 12

                        spacing: 12

                        // Application icon

                        Item {
                            Layout.preferredWidth: 32
                            Layout.preferredHeight: 32

                            Image {
                                id: appIcon

                                anchors.fill: parent

                                source: root.resolveIcon(
                                    entry.modelData.icon || ""
                                )

                                sourceSize.width: 32
                                sourceSize.height: 32

                                fillMode: Image.PreserveAspectFit
                                asynchronous: true

                                visible: status === Image.Ready
                            }

                            // Fallback icon

                            Image {
                                id: fallbackIcon

                                anchors.fill: parent

                                source: Quickshell.iconPath(
                                    "application-x-executable"
                                )

                                sourceSize.width: 32
                                sourceSize.height: 32

                                fillMode: Image.PreserveAspectFit

                                visible: appIcon.status === Image.Error
                                    || appIcon.status === Image.Null
                            }

                            // Fallback if the icon theme has no default icon

                            Rectangle {
                                anchors.fill: parent

                                radius: 8
                                color: "#3f3f46"

                                visible: fallbackIcon.visible
                                    && fallbackIcon.status !== Image.Ready

                                Text {
                                    anchors.centerIn: parent

                                    text: entry.modelData.name
                                        .charAt(0).toUpperCase()

                                    color: "#eeeeee"
                                    font.pixelSize: 16
                                    font.weight: Font.DemiBold
                                }
                            }
                        }

                        // Application information

                        ColumnLayout {
                            Layout.fillWidth: true

                            spacing: 2

                            Text {
                                Layout.fillWidth: true

                                text: entry.modelData.name
                                color: "#eeeeee"

                                font.pixelSize: 14
                                font.weight: Font.Medium

                                elide: Text.ElideRight
                            }

                            Text {
                                Layout.fillWidth: true

                                text: entry.modelData.genericName
                                    || entry.modelData.comment
                                    || ""

                                visible: text.length > 0

                                color: "#a1a1aa"
                                font.pixelSize: 11

                                elide: Text.ElideRight
                            }
                        }

                        // Selected application indicator

                        Text {
                            visible: entry.ListView.isCurrentItem

                            text: "↵"
                            color: "#a1a1aa"
                            font.pixelSize: 18
                        }
                    }

                    MouseArea {
                        anchors.fill: parent

                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor

                        onEntered: {
                            results.currentIndex = entry.index;
                        }

                        onClicked: {
                            root.launch(entry.modelData);
                        }
                    }
                }

                // Empty search results

                Text {
                    anchors.centerIn: parent

                    visible: results.count === 0

                    text: "No applications found"
                    color: "#71717a"
                    font.pixelSize: 14
                }
            }

            // Footer separator

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 1

                color: "#303036"
            }

            // Keyboard shortcuts

            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "↑ ↓ Navigate"
                    color: "#a1a1aa"
                    font.pixelSize: 11
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: "Enter Launch"
                    color: "#a1a1aa"
                    font.pixelSize: 11
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: "Esc Close"
                    color: "#a1a1aa"
                    font.pixelSize: 11
                }
            }
        }
    }
}