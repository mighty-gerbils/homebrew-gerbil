# Wsl-Run runs a shell script as root in the WSL2 distribution $Distro. The other
# scripts load this one.
$ErrorActionPreference = 'Stop'
$env:WSL_UTF8 = '1'     # otherwise wsl.exe itself writes UTF-16

function Wsl-Run([string]$What, [string]$Script) {
    Write-Host "== $What"
    # by way of a file: PowerShell and wsl.exe both change the quotes of an argument
    $file = Join-Path $PWD 'wsl-step.sh'
    [IO.File]::WriteAllText($file, "set -eu`n" + $Script.Replace("`r", '') + "`n")
    # wsl.exe starts in the current directory, as a path of /mnt
    wsl -d $Distro -u root -- sh ./wsl-step.sh
    $status = $LASTEXITCODE
    Remove-Item $file
    if ($status -ne 0) { throw "${What}: exit status $status" }
}
