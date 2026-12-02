pragma ComponentBehavior: Bound

import QtQuick
import Quickshell

// Logic for the card: one action that opens QS Bar Settings.
Item {
    id: svc

    property var pluginApi

    function openBarSettings() {
        Quickshell.execDetached(["ryoku-shell", "bar", "settings"]);
    }
}
