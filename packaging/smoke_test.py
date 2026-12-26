"""Starts a compiled Tactile with an empty profile and checks that it serves its page. Usage: smoke_test.py PATH"""
import json
import os
import subprocess
import sys
import tempfile
import time
import urllib.request
from pathlib import Path

home = Path(tempfile.mkdtemp())
app = subprocess.Popen([sys.argv[1], "--no-browser"], env={**os.environ, "TACTILE_HOME": str(home)},
                       stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
web = urllib.request.build_opener(urllib.request.ProxyHandler({}))
try:
    for _ in range(120):
        time.sleep(0.5)
        try:
            url = "http://127.0.0.1:%d" % json.loads((home / "instance.json").read_text())["port"]
            ping = json.loads(web.open(url + "/api/ping", timeout=5).read())
            break
        except (OSError, ValueError):
            if app.poll() is not None:
                sys.exit(f"Tactile stopped with code {app.returncode}.")
    else:
        sys.exit("Tactile did not start within a minute.")
    page = web.open(url + "/", timeout=5).read()
    if ping.get("app") != "Tactile" or b"splash-stage" not in page:
        sys.exit("Tactile started, but its page is wrong.")
    print("OK:", ping["app"], ping["version"], f"{len(page) // 1024} KB page")
finally:
    if sys.platform == "win32":
        subprocess.run(["taskkill", "/F", "/T", "/PID", str(app.pid)], capture_output=True)
    else:
        app.terminate()
