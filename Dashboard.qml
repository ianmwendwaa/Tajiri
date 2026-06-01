import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Item {
    width: 800; height: 600

    ColumnLayout{
        anchors.fill: parent
        anchors.margins: 24
        spacing: 10

        // Dashboard cards
        RowLayout{
            Layout.fillWidth: true
            spacing: 8

            Rectangle{
                color: "green"
                radius: 10

            }

            Rectangle{
                color: "green"
                radius: 10

            }
        }

        // Tabs (All, June, July...all the months since the app's inception)


        // "RecyclerView"
        ListView{
            model: 5
            delegate: Rectangle{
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
            implicitHeight: 50; implicitWidth: 50
            background: Rectangle{
                Layout.preferredHeight: 50; Layout.preferredWidth: 50
                radius: 50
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
