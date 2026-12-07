import QtQuick

// Themed multi-line text box. Grows with its text up to maxHeight, then scrolls.
Rectangle {
  id: box
  property var theme
  property alias text: edit.text
  property alias readOnly: edit.readOnly
  property alias editor: edit
  property string placeholder: ""
  property int minHeight: 72
  property int maxHeight: 180

  implicitHeight: Math.min(maxHeight, Math.max(minHeight, edit.implicitHeight + 16))
  radius: 0
  color: theme.field
  border.width: 1
  border.color: edit.activeFocus ? theme.fg : theme.line

  Flickable {
    id: flick
    anchors.fill: parent
    anchors.margins: 8
    clip: true
    contentWidth: width
    contentHeight: edit.implicitHeight
    flickableDirection: Flickable.VerticalFlick
    boundsBehavior: Flickable.StopAtBounds

    function ensureVisible(r) {
      if (contentY >= r.y) contentY = r.y
      else if (contentY + height <= r.y + r.height) contentY = r.y + r.height - height
    }

    TextEdit {
      id: edit
      width: flick.width
      height: Math.max(implicitHeight, flick.height)
      color: box.theme.fg
      selectionColor: box.theme.fg
      selectedTextColor: box.theme.bg
      font.family: box.theme.font
      font.pixelSize: box.theme.body
      textFormat: TextEdit.PlainText
      wrapMode: TextEdit.WrapAtWordBoundaryOrAnywhere
      selectByMouse: true
      persistentSelection: false
      onCursorRectangleChanged: if (activeFocus) flick.ensureVisible(cursorRectangle)
    }

    Text {
      textFormat: Text.PlainText
      visible: edit.text === "" && !edit.readOnly
      text: box.placeholder
      color: box.theme.muted
      font.family: box.theme.font
      font.pixelSize: box.theme.body
    }
  }

  // Thin scroll indicator, only when the text is taller than the box
  Rectangle {
    visible: flick.contentHeight > flick.height
    anchors.right: parent.right
    anchors.rightMargin: 3
    y: flick.y + flick.visibleArea.yPosition * flick.height
    width: 3
    height: Math.max(12, flick.visibleArea.heightRatio * flick.height)
    radius: 0
    color: box.theme.muted
  }
}
