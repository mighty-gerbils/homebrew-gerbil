# Install a Linux package of Gerbil in a WSL2 distribution and test it there.
#
# usage: wsl-check.ps1 -Distro Ubuntu-26.04 -Package FILE.deb -Tag v0.19
#
# check.sh of dist/container must be next to this script. It is for the
# distributions with apt, and it changes the one that it is given.
param(
    [Parameter(Mandatory)][string]$Distro,
    [Parameter(Mandatory)][string]$Package,
    [Parameter(Mandatory)][string]$Tag
)
$ErrorActionPreference = 'Stop'
$env:WSL_UTF8 = '1'     # otherwise wsl.exe itself writes UTF-16

function Wsl-Run([string]$What, [string]$Script) {
    Write-Host "== $What"
    # by way of a file: PowerShell and wsl.exe both change the quotes of an argument
    $file = Join-Path $PWD 'wsl-step.sh'
    [IO.File]::WriteAllText($file, "set -eu`n" + $Script.Replace("`r", '') + "`n")
    wsl -d $Distro -u root -- sh ./wsl-step.sh
    $status = $LASTEXITCODE
    Remove-Item $file
    if ($status -ne 0) { throw "${What}: exit status $status" }
}

# wsl.exe starts in the current directory, as a path of /mnt
Copy-Item $Package gerbil.deb
Copy-Item (Join-Path $PSScriptRoot 'check.sh') check-lf.sh
[IO.File]::WriteAllText("$PWD\check-lf.sh",
    [IO.File]::ReadAllText("$PWD\check-lf.sh").Replace("`r", ''))

Wsl-Run 'the system' @'
. /etc/os-release; echo "$PRETTY_NAME, Linux $(uname -r), $(uname -m), in $PWD"
case $(uname -r) in *WSL2*) ;; *) echo "this isn't WSL2" >&2; exit 1 ;; esac
'@
Wsl-Run 'install the package' @'
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
cp gerbil.deb /tmp/gerbil.deb
apt-get install -y -q --no-install-recommends /tmp/gerbil.deb nodejs
rm /tmp/gerbil.deb
'@
Wsl-Run 'check.sh' "sh ./check-lf.sh $Tag"
Wsl-Run 'compile in a directory of Windows' @'
# not a name with a space: gxc -exe of v0.19 can't compile there
mkdir -p on-windows; cd on-windows
export GERBIL_PATH="$PWD/.gerbil"
echo '(export main) (def (main . args) (displayln "hello from " (current-directory)))' > hello.ss
gxc -exe -o hello hello.ss
./hello
./hello | grep -q '^hello from /mnt/'
'@
Write-Host "OK $Distro"
