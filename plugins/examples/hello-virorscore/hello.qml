import QtQuick
import MuseScore

MuseScore {
    menuPath: "Plugins.Hello VirorScore"
    description: "VirorScore plugin starter example"

    onRun: {
        console.log("Hello from a MuseScore-compatible QML plugin.")
        Qt.quit()
    }
}
