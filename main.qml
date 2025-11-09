import QtQuick 6.9
import QtQuick.Controls 2.15
import QtQuick.Layouts
import Calculator 1.0

ApplicationWindow {
    visible: true
    width: 360
    height: 500
    title: "Calculator"

    CalculatorLogic { id: calculator }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        TextField {
            id: display
            Layout.fillWidth: true
            Layout.preferredHeight: 80
            font.pixelSize: 32
            horizontalAlignment: Text.AlignRight
            readOnly: true
            text: calculator.displayText
            padding: 12
            background: Rectangle {
                color: "lightgray"
                radius: 12
                border.color: "gray"
            }
        }

        GridLayout {
            columns: 4
            rowSpacing: 10
            columnSpacing: 10
            Layout.fillWidth: true
            Layout.fillHeight: true

            Button { text: "7"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("7") }
            Button { text: "8"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("8") }
            Button { text: "9"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("9") }
            Button { text: "/"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendOperator("/") }

            Button { text: "4"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("4") }
            Button { text: "5"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("5") }
            Button { text: "6"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("6") }
            Button { text: "*"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendOperator("*") }

            Button { text: "1"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("1") }
            Button { text: "2"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("2") }
            Button { text: "3"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("3") }
            Button { text: "-"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendOperator("-") }

            Button { text: "0"; font.pixelSize: 24; Layout.columnSpan: 2; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber("0") }
            Button { text: "."; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendNumber(".") }
            Button { text: "+"; font.pixelSize: 24; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.appendOperator("+") }

            Button { text: "="; font.pixelSize: 24; Layout.columnSpan: 4; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.calculate(); background: Rectangle { color: "lightgreen"; radius: 10 } }
            Button { text: "C"; font.pixelSize: 24; Layout.columnSpan: 4; Layout.fillWidth: true; Layout.fillHeight: true; onClicked: calculator.clear(); background: Rectangle { color: "lightcoral"; radius: 10 } }
        }
    }
}
