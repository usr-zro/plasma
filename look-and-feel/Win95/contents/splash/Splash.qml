import QtQuick 2.5
import QtQuick.Window 2.2
import org.kde.plasma.core 2.0 as PlasmaCore

Image {
    id: root
    source: "images/background.svg"
    fillMode: Image.PreserveAspectCrop

    // Ensure the root actually fills the screen
    anchors.fill: parent

    property int stage

    onStageChanged: {
        console.log("Current Stage: " + stage); // Debugging
        if (stage >= 2 && stage < 5) {
            introAnimation.running = true;
        } else if (stage >= 5) {
            busyIndicator.opacity = 0;
        }
    }

    Item {
        id: content
        anchors.fill: parent
        // Start at 1 for testing; change back to 0 once confirmed working
        opacity: 1

        Image {
            id: busyIndicator
            anchors.centerIn: parent
            source: "images/logo.svg"
            width: 64
            height: 64

            RotationAnimator on rotation {
                from: 0
                to: 360
                duration: 3000
                loops: Animation.Infinite
                running: true // Make sure it starts immediately
            }
        }

        Row {
            spacing: 10
            anchors {
                bottom: parent.bottom
                right: parent.right
                margins: 20
            }
            Text {
                color: "white"
                text: "Plasma made by KDE"
                // Simplified for debugging
                renderType: Text.QtRendering
            }
        }
    }

    OpacityAnimator {
        id: introAnimation
        target: content
        from: 0
        to: 1
        duration: 1000
    }
}
