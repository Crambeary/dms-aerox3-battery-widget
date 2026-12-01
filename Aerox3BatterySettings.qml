import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins
import qs.DCommon.Widgets

PluginSettings {
    id: root
    pluginId: "aerox3Battery"

    StyledText {
        width: parent.width
        text: "Aerox 3 Battery"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: "SteelSeries Aerox 3 Wireless Gen 2 battery level, polled every 2 minutes via rivalcfg. Sends a desktop notification at 20%, 15%, 10%, and 5%."
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    StyledRect {
        width: parent.width
        height: 1
        color: Theme.surfaceVariant
    }

    StyledText {
        text: "Bar Display"
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.DemiBold
        color: Theme.surfaceText
    }

    ToggleSetting {
        settingKey: "showPercentage"
        label: "Show Percentage"
        description: "Show the battery percentage as text next to the bar icon"
        defaultValue: false
    }

    ToggleSetting {
        settingKey: "showColors"
        label: "Show Battery-State Colors"
        description: "Color the icon by battery state (low/charging/fully charged) instead of always neutral"
        defaultValue: true
    }

    ToggleSetting {
        settingKey: "showChargingIndicator"
        label: "Show Charging Indicator"
        description: "Show a small bolt glyph next to the icon while charging"
        defaultValue: true
    }

    StyledRect {
        width: parent.width
        height: infoColumn.implicitHeight + Theme.spacingL * 2
        radius: Theme.cornerRadius
        color: Theme.surface

        Column {
            id: infoColumn
            anchors.fill: parent
            anchors.margins: Theme.spacingL
            spacing: Theme.spacingM

            Row {
                spacing: Theme.spacingM

                DIcon {
                    name: "info"
                    size: Theme.iconSize
                    color: Theme.primary
                    anchors.verticalCenter: parent.verticalCenter
                }

                StyledText {
                    text: "Requirements"
                    font.pixelSize: Theme.fontSizeMedium
                    font.weight: Font.Medium
                    color: Theme.surfaceText
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            StyledText {
                text: "Reads the battery via a patched copy of rivalcfg vendored in this plugin (the released package doesn't support this mouse's USB PID yet) — no separate rivalcfg install needed. Two things still need a one-time setup: the hidapi Python module, and a udev rule granting hidraw access to this mouse.\n\nRun setup.sh in the plugin's install directory to check and fix both — it's safe to re-run any time. If the bar icon shows a puzzle piece instead of a battery, open the popout for a button that copies the exact command to your clipboard.\n\n• Left click: open the status popout\n• Right click: refresh immediately"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.surfaceVariantText
                wrapMode: Text.WordWrap
                width: parent.width
                lineHeight: 1.4
            }
        }
    }
}
