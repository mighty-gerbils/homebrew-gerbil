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
. (Join-Path $PSScriptRoot 'wsl-run.ps1')

Copy-Item $Package gerbil.deb
[IO.File]::WriteAllText((Join-Path $PWD 'check-lf.sh'),
    [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'check.sh')).Replace("`r", ''))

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

# Windows passes connections to its localhost on to WSL2
Copy-Item (Join-Path $PSScriptRoot 'hello-server.ss') on-windows
Wsl-Run 'compile an HTTP server' @'
cd on-windows
export GERBIL_PATH="$PWD/.gerbil"
gxc -exe -o hello-server hello-server.ss
'@
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
foreach ($address in '0.0.0.0:8080', '127.0.0.1:8081') {
    Write-Host "== from Windows to a server in WSL2 at $address"
    $url = "http://localhost:$($address.Split(':')[1])/"
    $server = Start-Process wsl -PassThru -NoNewWindow `
        -ArgumentList "-d $Distro -u root -- ./on-windows/hello-server inet4:$address"
    try {
        curl.exe -sS --fail --max-time 10 --retry 10 --retry-delay 2 --retry-all-errors -o page.html $url
        if ($LASTEXITCODE) { throw "curl.exe can't reach $url" }
        $page = Get-Content -Raw page.html
        Write-Host "curl.exe: $page"
        if ($page -notlike '*hello from Gerbil, GET*') { throw "curl.exe got another page from $url" }

        # a new profile, so that it doesn't hand the URL to an Edge that is already running
        $browser = Start-Process $edge -PassThru -RedirectStandardOutput edge.html `
            -RedirectStandardError edge.log -ArgumentList @('--headless', '--disable-gpu',
                '--no-first-run', "--user-data-dir=`"$PWD\edge-profile`"", '--dump-dom', $url)
        if (-not $browser.WaitForExit(60000)) { $browser.Kill($true); throw 'Edge: more than 60 seconds' }
        $page = Get-Content -Raw edge.html
        Write-Host "Edge: $page"
        if ($page -notlike '*hello from Gerbil, GET*') {
            Get-Content edge.log | Write-Host
            throw "Edge doesn't show the page of $url"
        }
    } finally {
        if (-not $server.HasExited) { $server.Kill($true) }
    }
}
Write-Host "OK $Distro"
