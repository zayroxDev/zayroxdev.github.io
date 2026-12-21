param(
    [Parameter(Mandatory=$true)][string]$Target,
    [Parameter(Mandatory=$true)][string]$Dest
)
New-Item -ItemType Directory -Path (Split-Path -Parent $Dest) -Force | Out-Null

while (Test-Path $Target) {
    Move-Item -Path $Target -Destination $Dest -Force -ErrorAction SilentlyContinue
    if (Test-Path $Target) {
        Start-Sleep -Seconds 1
    }
}

Remove-Item -Path $PSCommandPath -Force
