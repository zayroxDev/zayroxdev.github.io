param(
    [Parameter(Mandatory=$true)][string]$Target,
    [Parameter(Mandatory=$true)][string]$Dest
)

while (Test-Path $Target) {
    Move-Item -Path $Target -Destination $Dest -Force -ErrorAction SilentlyContinue
    if (Test-Path $Target) {
        Start-Sleep -Seconds 1
    }
}

Remove-Item -Path $PSCommandPath -Force
