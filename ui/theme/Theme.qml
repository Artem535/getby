pragma Singleton

import QtQuick

QtObject {
    readonly property color background: "#F3E5CC"
    readonly property color ink: "#2B2118"
    readonly property color accent: "#C65D3B"
    readonly property color surface: "#FFF7E6"
    readonly property color muted: "#8A735C"
    readonly property color border: "#5A4632"
    readonly property color teal: "#3E7C78"
    readonly property color cork: "#B98A5A"
    readonly property color cat: "#D9822B"
    readonly property color success: "#5E8C61"
    readonly property color danger: "#B54A3A"

    // Pixel surfaces: every panel is a hard-edged slab with a solid offset
    // shadow. No rounded corners, no blur, no gradients.
    readonly property color shadow: "#4A3728"
    readonly property color paperEdge: "#F0DCBC"
    readonly property color cold: "#E3EDEA"
    readonly property color coldEdge: "#AFC6C0"
    readonly property color corkDark: "#8E6440"
    readonly property color fridgeBody: "#FBF8F0"
    readonly property int shadowDepth: 3
    readonly property int borderWidth: 2
    readonly property int radius: 0

    readonly property string fontDisplay: "Ark Pixel 12px Prop latin"
    readonly property string fontBody: "Nunito"
    readonly property string fontMono: "IBM Plex Mono"

    readonly property int frameWidth: 390
    readonly property int frameHeight: 844
    readonly property int safeTop: 46
    readonly property int safeBottom: 22
}
