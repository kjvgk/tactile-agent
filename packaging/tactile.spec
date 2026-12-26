# PyInstaller recipe for Windows, macOS and Linux. Run it from the repository root:
#   python -m PyInstaller packaging/tactile.spec
import re
import sys
import tkinter  # noqa: F401  The folder picker needs it, so stop here if this Python came without it.
from pathlib import Path

root = Path(SPECPATH).parent
version = re.search(r'APP_VERSION = "([\d.]+)"', (root / "tactile.py").read_text(encoding="utf-8")).group(1)
win, mac = sys.platform == "win32", sys.platform == "darwin"

a = Analysis(
    [str(root / "tactile.py")],
    # tactile.py goes in as a file too: the app's own installer page hands it out.
    datas=[(str(root / "ui" / "index.html"), "ui"), (str(root / "tactile.py"), ".")],
    hiddenimports=["tkinter", "tkinter.filedialog"],
    excludes=["unittest", "pydoc", "test", "lib2to3", "setuptools", "pip"],
)
pyz = PYZ(a.pure)

info = None
if win:
    from PyInstaller.utils.win32.versioninfo import (
        FixedFileInfo, StringFileInfo, StringStruct, StringTable, VarFileInfo, VarStruct, VSVersionInfo)
    nums = tuple(([int(n) for n in version.split(".")] + [0, 0, 0, 0])[:4])
    info = VSVersionInfo(
        ffi=FixedFileInfo(filevers=nums, prodvers=nums),
        kids=[
            StringFileInfo([StringTable("040904B0", [
                StringStruct("FileDescription", "Tactile coding agent"),
                StringStruct("FileVersion", version),
                StringStruct("ProductName", "Tactile"),
                StringStruct("ProductVersion", version),
                StringStruct("OriginalFilename", "Tactile.exe")])]),
            VarFileInfo([VarStruct("Translation", [1033, 1200])]),
        ])

common = dict(console=False, upx=False, version=info,
              icon=str(root / "packaging" / ("tactile.icns" if mac else "tactile.ico")) if win or mac else None)
if mac:
    exe = EXE(pyz, a.scripts, exclude_binaries=True, name="Tactile", **common)
    app = BUNDLE(
        COLLECT(exe, a.binaries, a.datas, name="Tactile"),
        name="Tactile.app", icon=common["icon"], bundle_identifier="app.tactile.agent", version=version,
        # Tactile's window is a browser window, so the background process needs no Dock icon.
        info_plist={"LSUIElement": True, "NSHighResolutionCapable": True})
else:
    exe = EXE(pyz, a.scripts, a.binaries, a.datas, name="Tactile" if win else "tactile", **common)
