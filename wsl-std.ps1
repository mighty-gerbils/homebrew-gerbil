# Run a part of the tests of std in a WSL2 distribution, see std-check.sh.
#
# usage: wsl-std.ps1 -Distro Ubuntu-26.04 -Package FILE.deb -Sources gerbil-v0.19.tar.gz -Part 1 -Parts 4
#
# The results go to the directory "results".
param(
    [Parameter(Mandatory)][string]$Distro,
    [Parameter(Mandatory)][string]$Package,
    [Parameter(Mandatory)][string]$Sources,
    [int]$Part = 1,
    [int]$Parts = 1
)
. (Join-Path $PSScriptRoot 'wsl-run.ps1')

Copy-Item $Package gerbil.deb
Copy-Item $Sources gerbil.tar.gz
foreach ($script in 'std-check.sh', 'std-tests.sh') {
    $text = [IO.File]::ReadAllText((Join-Path $PSScriptRoot $script)).Replace("`r", '')
    [IO.File]::WriteAllText((Join-Path $PWD $script), $text)
}
Wsl-Run "std, part $Part of $Parts" @"
uname -r; nproc; free -m
sh ./std-check.sh gerbil.deb gerbil.tar.gz results $Part $Parts
"@
