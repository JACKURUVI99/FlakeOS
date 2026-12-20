import QtQuick
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "flakeos.system-update"

  readonly property var updateService: bar && bar.shell ? bar.shell.firstPartyServiceFor("flakeos.system-update") : null
  readonly property bool updateAvailable: !!(updateService && updateService.updateAvailable)

  function runUpdate() {
    if (root.bar) root.bar.run("flakeos-launch-floating-terminal-with-presentation flakeos-update")
  }

  visible: updateAvailable
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "\uf021"
    slotSize: Style.bar.statusSlot
    tooltipText: I18n.t("bar.pendingUpdates")
    onPressed: root.runUpdate()
  }
}
