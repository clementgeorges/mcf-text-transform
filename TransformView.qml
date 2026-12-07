import QtQuick
import QtQuick.Layouts
import "Transforms.js" as T

// Text in, pick a format, result out.
Column {
  id: view
  property var theme
  property string mode: "upper"
  signal copyRequested(string value)
  spacing: 10

  readonly property string output: T.apply(view.mode, input.text)

  function focusInput() { input.editor.forceActiveFocus() }

  RowLayout {
    width: parent.width
    Text {
      textFormat: Text.PlainText
      Layout.fillWidth: true
      text: "Your text"
      color: view.theme.muted
      font.family: view.theme.font
      font.pixelSize: view.theme.small
    }
    Text {
      textFormat: Text.PlainText
      text: T.counts(input.text)
      color: view.theme.muted
      font.family: view.theme.font
      font.pixelSize: view.theme.small
    }
  }

  TextBox {
    id: input
    theme: view.theme
    width: parent.width
    placeholder: "Type or paste text here (Ctrl+V)"
  }

  Text {
    textFormat: Text.PlainText
    text: "Convert to"
    color: view.theme.muted
    font.family: view.theme.font
    font.pixelSize: view.theme.small
  }

  Grid {
    width: parent.width
    columns: 3
    columnSpacing: 6
    rowSpacing: 6
    Repeater {
      model: T.formats
      delegate: Chip {
        required property var modelData
        theme: view.theme
        width: (view.width - 12) / 3
        text: modelData.label
        selected: view.mode === modelData.id
        onClicked: view.mode = modelData.id
      }
    }
  }

  Text {
    textFormat: Text.PlainText
    text: "Result"
    color: view.theme.muted
    font.family: view.theme.font
    font.pixelSize: view.theme.small
  }

  TextBox {
    id: result
    theme: view.theme
    width: parent.width
    readOnly: true
    minHeight: 48
    text: view.output
  }

  RowLayout {
    width: parent.width
    spacing: 6
    Chip {
      theme: view.theme
      Layout.fillWidth: true
      Layout.preferredWidth: 1
      text: "Copy result"
      enabled: view.output !== ""
      onClicked: view.copyRequested(view.output)
    }
    Chip {
      theme: view.theme
      Layout.fillWidth: true
      Layout.preferredWidth: 1
      text: "Use as input"
      enabled: view.output !== "" && view.output !== input.text
      onClicked: { input.text = view.output; view.focusInput() }
    }
    Chip {
      theme: view.theme
      Layout.fillWidth: true
      Layout.preferredWidth: 1
      text: "Clear"
      enabled: input.text !== ""
      onClicked: { input.text = ""; view.focusInput() }
    }
  }
}
