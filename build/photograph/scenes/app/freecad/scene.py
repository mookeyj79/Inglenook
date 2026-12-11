# FreeCAD's part of the app scene, once the window is up: a small part made in
# PartDesign (so its faces take the theme's shape color), one face selected, the
# Report view and the Python console docked below, and one message of each kind.
# Changes no color: every color comes from the theme.
import FreeCAD as App
import FreeCADGui as Gui
from PySide import QtCore, QtGui, QtWidgets


def build():
    Gui.activateWorkbench("PartDesignWorkbench")
    doc = App.newDocument("Hearth")
    body = doc.addObject("PartDesign::Body", "Body")
    base = body.newObject("PartDesign::AdditiveBox", "Hearthstone")
    base.Length, base.Width, base.Height = 60, 40, 10
    hole = body.newObject("PartDesign::SubtractiveCylinder", "Flue")
    hole.Radius, hole.Height = 7, 10
    hole.Placement.Base = App.Vector(18, 20, 0)
    post = body.newObject("PartDesign::AdditiveCylinder", "Andiron")
    post.Radius, post.Height = 6, 16
    post.Placement.Base = App.Vector(44, 20, 10)
    doc.recompute()

    view = Gui.ActiveDocument.ActiveView
    view.setActiveObject("pdbody", body)
    view.viewIsometric()
    view.fitAll()

    mw = Gui.getMainWindow()
    mw.showNormal()
    mw.resize(1360, 860)
    report = mw.findChild(QtWidgets.QDockWidget, "Report view")
    console = mw.findChild(QtWidgets.QDockWidget, "Python console")
    for dock in (report, console):
        dock.setFloating(False)
        dock.show()
    mw.addDockWidget(QtCore.Qt.BottomDockWidgetArea, report)
    mw.splitDockWidget(report, console, QtCore.Qt.Horizontal)

    # Log messages on only now, after the recompute's own timing logs (stage.py).
    App.ParamGet("User parameter:BaseApp/Preferences/OutputWindow").SetBool("checkLogging", True)
    App.Console.PrintMessage("Opened Hearth: one body, three features\n")
    App.Console.PrintLog("Recomputed Hearth in 0.02 s\n")
    App.Console.PrintWarning("Andiron: the cylinder touches the edge of Hearthstone\n")
    App.Console.PrintError("Flue: sketch is missing, kept the last good shape\n")
    Gui.Selection.addSelection(doc.Name, body.Name, "Face6")
    QtWidgets.QApplication.setCursorFlashTime(0)


QtCore.QTimer.singleShot(1500, build)
