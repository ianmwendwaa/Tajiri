import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    color: "white"

    ColumnLayout{
        anchors.fill: parent
        anchors.margins: 24
        spacing: 10

        // Dashboard cards
        RowLayout{
            Layout.fillWidth: true
            spacing: 8

            Rectangle{
                Layout.preferredHeight: 200; Layout.preferredWidth: 500;
                color: "green"
                radius: 10

            }

            Rectangle{
                Layout.preferredHeight: 200; Layout.preferredWidth: 500;
                color: "green"
                radius: 10

            }
            Item{
                Layout.fillWidth: true
            }
        }

        // Tabs (All, June, July...all the months since the app's inception). In the meantime, this is a placeholder
        RowLayout{
            spacing: 10
            Repeater{
                model: ["All", "June", "July", "August", "September","October"]
                delegate: Rectangle{
                    Layout.preferredHeight: 50; Layout.preferredWidth: 100;
                    color: "green"
                    radius: 10
                }
            }
        }


        // "RecyclerView"
        ListView{
            model: 5
            delegate: Rectangle{
                Layout.preferredHeight: 350; Layout.preferredWidth: 500;
                Layout.fillWidth: true
                color: "green"
                radius: 10

                Item{
                    Layout.preferredHeight: 5
                }
            }
        }

        // FAB
        Button{
            id: fabBtn
            implicitHeight: 100; implicitWidth: 100
            background: Rectangle{
                Layout.preferredHeight: 100; Layout.preferredWidth: 100
                Layout.alignment: Qt.AlignRight
                radius: 150
                color: "green"

            }
            onClicked: {
                console.log("FAB btn clicked")
            }
        }
        Item{
            Layout.fillHeight: true
        }
    }
}
