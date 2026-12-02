// Monochrome SDDM theme: solid black, clock, user + password fields, matching hyprlock.
import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: config.bg0

    property int sessionIndex: sessionModel.lastIndex
    property bool failed: false

    function doLogin() {
        failed = false
        sddm.login(user.text, pass.text, sessionIndex)
    }

    component Field: TextField {
        width: 280
        height: 40
        anchors.horizontalCenter: parent.horizontalCenter
        horizontalAlignment: TextInput.AlignHCenter
        color: config.fg0
        placeholderTextColor: config.mute
        selectionColor: config.fg1
        selectedTextColor: config.bg0
        font.family: config.font
        font.pixelSize: 15
        background: Rectangle {
            color: config.bg0
            radius: 6
            border.width: 1
            border.color: parent.activeFocus && parent.text.length > 0 ? config.fg0 : config.line
        }
        Keys.onReturnPressed: root.doLogin()
        Keys.onEnterPressed: root.doLogin()
    }

    component Link: Text {
        property var action
        color: hover.hovered ? config.fg0 : config.mute
        font.family: config.font
        font.pixelSize: 14
        HoverHandler { id: hover }
        TapHandler { onTapped: parent.action() }
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            failed = true
            pass.text = ""
            pass.forceActiveFocus()
        }
    }

    Timer {
        interval: 1000; running: true; repeat: true; triggeredOnStart: true
        onTriggered: {
            clock.text = Qt.formatTime(new Date(), "HH:mm")
            date.text = Qt.formatDate(new Date(), "dddd, d MMMM")
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 12

        Text {
            id: clock
            anchors.horizontalCenter: parent.horizontalCenter
            color: config.fg0
            font.family: config.font
            font.pixelSize: 86
        }

        Text {
            id: date
            anchors.horizontalCenter: parent.horizontalCenter
            color: config.fg2
            font.family: config.font
            font.pixelSize: 18
            bottomPadding: 28
        }

        Field {
            id: user
            text: userModel.lastUser
            placeholderText: "user"
            KeyNavigation.tab: pass
        }

        Field {
            id: pass
            echoMode: TextInput.Password
            passwordCharacter: "•"
            placeholderText: "password"
            focus: true
            KeyNavigation.tab: user
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.failed ? "  wrong password  " : " "
            color: config.bg0
            font.family: config.font
            font.pixelSize: 14
            Rectangle {
                anchors.fill: parent
                z: -1
                color: root.failed ? config.fg0 : "transparent"
                radius: 3
            }
        }
    }

    // Session and power, bottom edge
    Row {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 24
        spacing: 28

        Link {
            text: sessionModel.data(sessionModel.index(root.sessionIndex, 0), Qt.UserRole + 4) || "session"
            action: function() { root.sessionIndex = (root.sessionIndex + 1) % sessionModel.rowCount() }
        }
        Link { text: "suspend";  visible: sddm.canSuspend;  action: function() { sddm.suspend() } }
        Link { text: "reboot";   visible: sddm.canReboot;   action: function() { sddm.reboot() } }
        Link { text: "shutdown"; visible: sddm.canPowerOff; action: function() { sddm.powerOff() } }
    }

    Component.onCompleted: {
        if (user.text.length === 0) user.forceActiveFocus()
        else pass.forceActiveFocus()
    }
}
