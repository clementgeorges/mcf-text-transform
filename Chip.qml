import QtQuick

// Small themed toggle/button. Selected = inverted theme colours.
Rectangle {
  id: chip
  property var theme
  property string text: ""
  property bool selected: false
  property bool enabled2: true
  signal clicked()

  implicitWidth: label.implicitWidth + 16
  implicitHeight: label.implicitHeight + 8
  radius: theme.radius
  opacity: enabled2 ? 1 : 0.4
  color: selected ? theme.fg : (mouse.containsMouse && enabled2 ? theme.hover : "transparent")
  border.width: 1
  border.color: selected ? theme.fg : theme.line

  Text {
    id: label
    anchors.centerIn: parent
    width: Math.min(implicitWidth, chip.width - 8)
    horizontalAlignment: Text.AlignHCenter
    elide: Text.ElideRight
    text: chip.text
    color: chip.selected ? chip.theme.bg : chip.theme.fg
    font.family: chip.theme.font
    font.pixelSize: chip.theme.small
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    enabled: chip.enabled2
    cursorShape: Qt.PointingHandCursor
    onClicked: chip.clicked()
  }
}
