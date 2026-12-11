# FreeCAD's part of the app scene, before it starts: no Start page, no update checks,
# no animations, the Report view showing warnings and errors (logs once the scene is
# built), and the editor font.
# Run by FreeCADCmd. Changes no color: the theme was applied by the recipe's apply steps.
import FreeCAD


def group(path):
    return FreeCAD.ParamGet("User parameter:BaseApp/Preferences/" + path)


group("Mod/Start").SetBool("ShowOnStartup", False)
group("Mod/Start").SetBool("FirstStart2024", False)
group("Addons").SetBool("AutoCheck", False)
group("General").SetString("AutoloadModule", "PartDesignWorkbench")
group("View").SetBool("UseNavigationAnimations", False)
group("View").SetBool("ShowFPS", False)
# No timecode on each line, and log messages off until the scene's own: FreeCAD logs
# every recompute with its timings, which differ on every take.
group("OutputWindow").SetBool("checkShowReportTimecode", False)
group("OutputWindow").SetBool("checkLogging", False)
group("OutputWindow").SetBool("checkWarning", True)
group("OutputWindow").SetBool("checkError", True)
group("OutputWindow").SetBool("checkShowReportViewOnWarning", False)
group("OutputWindow").SetBool("checkShowReportViewOnError", False)
group("Editor").SetString("Font", "BlexMono Nerd Font Mono")
group("Editor").SetInt("FontSize", 10)
group("NotificationArea").SetBool("NotificationAreaEnabled", False)
FreeCAD.saveParameter()
