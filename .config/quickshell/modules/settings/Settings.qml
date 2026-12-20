import Quickshell
import Quickshell.Io

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

FloatingWindow {
    id: root

    title: "Settings"
    visible: false

    implicitWidth: 1000
    implicitHeight: 720

    minimumSize: Qt.size(800, 600)

    color: "#111113"

    property string currentPage: "Appearance"

    readonly property var categories: [
        {
            name: "Personalization",
            pages: [
                { name: "Appearance", icon: "preferences-desktop-theme" },
                { name: "Wallpapers", icon: "preferences-desktop-wallpaper" },
                { name: "Bar", icon: "preferences-desktop" }
            ]
        },
        {
            name: "System",
            pages: [
                { name: "Displays", icon: "video-display" },
                { name: "Audio", icon: "audio-volume-high" },
                { name: "Bluetooth", icon: "bluetooth" },
                { name: "Network", icon: "network-wireless" }
            ]
        },
        {
            name: "Hyprland",
            pages: [
                { name: "Desktop", icon: "preferences-system-windows" },
                { name: "Input", icon: "input-keyboard" },
                { name: "Keybinds", icon: "preferences-desktop-keyboard-shortcuts" }
            ]
        },
        {
            name: "General",
            pages: [
                { name: "Notifications", icon: "preferences-system-notifications" },
                { name: "About", icon: "help-about" }
            ]
        }
    ]

    // Window management

    function open(): void {
        root.visible = true;
    }

    function close(): void {
        root.visible = false;
    }

    function toggle(): void {
        root.visible = !root.visible;
    }

    function navigate(page: string): void {
        root.currentPage = page;
        root.open();
    }

    // IPC

    IpcHandler {
        target: "settings"

        function open(): void {
            root.open();
        }

        function close(): void {
            root.close();
        }

        function toggle(): void {
            root.toggle();
        }

        function navigate(page: string): void {
            root.navigate(page);
        }
    }

    // Window layout

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // Sidebar

        Rectangle {
            Layout.preferredWidth: 230
            Layout.fillHeight: true

            color: "#18181b"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16

                spacing: 16

                // Sidebar header

                RowLayout {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40

                    spacing: 12

                    Image {
                        Layout.preferredWidth: 26
                        Layout.preferredHeight: 26

                        source: Quickshell.iconPath(
                            "preferences-system"
                        )

                        fillMode: Image.PreserveAspectFit
                    }

                    Text {
                        text: "Settings"
                        color: "#eeeeee"

                        font.pixelSize: 22
                        font.weight: Font.DemiBold
                    }
                }

                // Navigation

                ScrollView {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    contentWidth: availableWidth
                    clip: true

                    ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                    ColumnLayout {
                        width: parent.width
                        spacing: 18

                        Repeater {
                            model: root.categories

                            delegate: ColumnLayout {
                                id: category

                                required property var modelData

                                Layout.fillWidth: true

                                spacing: 4

                                Text {
                                    Layout.leftMargin: 10
                                    Layout.bottomMargin: 4

                                    text: category.modelData.name
                                    color: "#71717a"

                                    font.pixelSize: 11
                                    font.weight: Font.DemiBold
                                }

                                Repeater {
                                    model: category.modelData.pages

                                    delegate: SidebarItem {
                                        required property var modelData

                                        Layout.fillWidth: true

                                        label: modelData.name
                                        iconName: modelData.icon

                                        selected:
                                            root.currentPage === label

                                        onClicked: {
                                            root.currentPage = label;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                // Sidebar footer

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 1

                    color: "#303036"
                }

                Text {
                    Layout.leftMargin: 10

                    text: "Version 0.1.0"
                    color: "#71717a"

                    font.pixelSize: 11
                }
            }
        }

        // Sidebar separator

        Rectangle {
            Layout.preferredWidth: 1
            Layout.fillHeight: true

            color: "#303036"
        }

        // Settings content

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 28

                spacing: 20

                // Page header

                ColumnLayout {
                    Layout.fillWidth: true

                    spacing: 6

                    Text {
                        text: root.currentPage
                        color: "#eeeeee"

                        font.pixelSize: 30
                        font.weight: Font.DemiBold
                    }

                    Text {
                        Layout.fillWidth: true

                        text: root.pageDescription(root.currentPage)
                        color: "#a1a1aa"

                        font.pixelSize: 14
                        wrapMode: Text.WordWrap
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 1

                    color: "#303036"
                }

                // Page contents

                Loader {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    sourceComponent: placeholderPage
                }
            }
        }
    }

    // Page descriptions

    function pageDescription(page: string): string {
        switch (page) {
            case "Appearance":
                return "Personalize the look and feel of your desktop.";

            case "Wallpapers":
                return "Manage your desktop backgrounds.";

            case "Bar":
                return "Customize your desktop status bar.";

            case "Displays":
                return "Manage connected monitors and display settings.";

            case "Audio":
                return "Manage audio devices and application volumes.";

            case "Bluetooth":
                return "Discover and manage Bluetooth devices.";

            case "Network":
                return "Manage your network connections.";

            case "Desktop":
                return "Configure Hyprland window behavior and appearance.";

            case "Input":
                return "Configure your keyboard, mouse and touchpad.";

            case "Keybinds":
                return "Manage Hyprland keyboard shortcuts.";

            case "Notifications":
                return "Configure desktop notifications.";

            case "About":
                return "View information about your system and desktop shell.";

            default:
                return "";
        }
    }

    // Placeholder page

    Component {
        id: placeholderPage

        Item {
            ColumnLayout {
                anchors.centerIn: parent

                spacing: 12

                Image {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.preferredWidth: 48
                    Layout.preferredHeight: 48

                    source: Quickshell.iconPath(
                        "preferences-system"
                    )

                    opacity: 0.5
                    fillMode: Image.PreserveAspectFit
                }

                Text {
                    Layout.alignment: Qt.AlignHCenter

                    text: root.currentPage
                    color: "#eeeeee"

                    font.pixelSize: 20
                    font.weight: Font.Medium
                }

                Text {
                    Layout.alignment: Qt.AlignHCenter

                    text: "Coming soon"
                    color: "#71717a"

                    font.pixelSize: 13
                }
            }
        }
    }

    // Reusable sidebar item

    component SidebarItem: Rectangle {
        id: item

        property string label
        property string iconName
        property bool selected: false

        signal clicked()

        implicitHeight: 38

        radius: 8

        color: selected ? "#303036"
            : mouse.containsMouse ? "#232327"
                : "transparent"

        Behavior on color {
            ColorAnimation {
                duration: 100
            }
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 10
            anchors.rightMargin: 10

            spacing: 10

            Image {
                Layout.preferredWidth: 18
                Layout.preferredHeight: 18

                source: Quickshell.iconPath(
                    item.iconName,
                    "preferences-system"
                )

                fillMode: Image.PreserveAspectFit

                opacity: item.selected ? 1.0 : 0.65
            }

            Text {
                Layout.fillWidth: true

                text: item.label

                color: item.selected
                    ? "#eeeeee"
                    : "#a1a1aa"

                font.pixelSize: 13
                font.weight: item.selected
                    ? Font.Medium
                    : Font.Normal
            }
        }

        MouseArea {
            id: mouse

            anchors.fill: parent

            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor

            onClicked: item.clicked()
        }
    }
}