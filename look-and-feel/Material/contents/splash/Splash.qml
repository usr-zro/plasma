import QtQuick
import QtQuick.Controls
import org.kde.plasma.core 2.0 as PlasmaCore

Image {
    id: root
    source: "images/background.jpg"
    fillMode: Image.PreserveAspectCrop

    property int stage: 0

    property var currentTime: new Date()

    Timer {
        interval: 1000
        repeat: true
        running: true
        onTriggered: root.currentTime = new Date()
    }

    onStageChanged: {
        if (stage === 1) {
            introAnimation.running = true
        }
    }

    Column {
        spacing: 10
        anchors {
            top: parent.top
            horizontalCenter: parent.horizontalCenter
            margins: 50
        }

        Text {
            text: Qt.formatDate(root.currentTime, Qt.DefaultLocaleLongDate)
            font.pointSize: 22
            color: "mintcream"
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            text: Qt.formatTime(root.currentTime, "hh:mm:ss")
            font.pointSize: 40
            color: "mintcream"
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    Row {
        id: footer
        spacing: 10
        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
            margins: 30
        }

        Text {
            color: "#eff0f1"
            text: "Plasma made by KDE"
            anchors.verticalCenter: parent.verticalCenter
        }

        Image {
            id: kdeLogo
            source: "images/kde.svgz"
            sourceSize.height: 48
            sourceSize.width: 48
        }
    }

    Rectangle {
        id: topRect
        y: root.height * 0.8
        radius: 3
        color: "#212121"
        anchors.horizontalCenter: parent.horizontalCenter
        height: 6
        width: root.width * 0.2

        Rectangle {
            radius: 3
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            width: (parent.width / 6) * Math.max(0, stage)
            color: "#FFFFFF"

            Behavior on width {
                PropertyAnimation {
                    duration: 250
                    easing.type: Easing.InOutQuad
                }
            }
        }
    }

    SequentialAnimation {
        id: introAnimation
        loops: Animation.Infinite

        PropertyAnimation {
            target: kdeLogo
            property: "scale"
            from: 0.9; to: 1.1
            duration: 800
            easing.type: Easing.InBack
        }
        PropertyAnimation {
            target: kdeLogo
            property: "scale"
            from: 1.1; to: 0.9
            duration: 800
            easing.type: Easing.OutBack
        }
    }
}
