# Applies a preference pack the way FreeCAD's theme list does (Edit > Preferences >
# General > Theme), for a take with no one at the keyboard: it merges the pack's .cfg
# into the user settings, then runs the pack's post.FCMacro, as PreferencePack::apply
# does in FreeCAD's source. Run by FreeCADCmd: FREECAD_PACK=<pack folder> freecadcmd apply.py.
# Changes no color of its own: every color comes from the pack.
import os
import xml.etree.ElementTree as ET

import FreeCAD

pack = os.environ["FREECAD_PACK"]
name = os.path.basename(pack.rstrip("/"))

setters = {
    "FCText": lambda g, k, v: g.SetString(k, v or ""),
    "FCBool": lambda g, k, v: g.SetBool(k, v == "1"),
    "FCInt": lambda g, k, v: g.SetInt(k, int(v)),
    "FCUInt": lambda g, k, v: g.SetUnsigned(k, int(v)),
    "FCFloat": lambda g, k, v: g.SetFloat(k, float(v)),
}


def merge(node, path):
    for child in node:
        if child.tag == "FCParamGroup":
            merge(child, path + "/" + child.get("Name"))
        elif child.tag in setters:
            value = child.text if child.tag == "FCText" else child.get("Value")
            setters[child.tag](FreeCAD.ParamGet("User parameter:" + path), child.get("Name"), value)


root = ET.parse(os.path.join(pack, name + ".cfg")).getroot()
merge(root.find("FCParamGroup[@Name='Root']/FCParamGroup[@Name='BaseApp']"), "BaseApp")

macro = os.path.join(pack, "post.FCMacro")
if os.path.exists(macro):
    with open(macro) as f:
        exec(compile(f.read(), macro, "exec"), {"__name__": "__main__"})
FreeCAD.saveParameter()
