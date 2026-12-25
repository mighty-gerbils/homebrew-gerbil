# Gerbil on Windows

Gerbil runs on Windows in [WSL2](https://learn.microsoft.com/windows/wsl/), which
is Linux inside Windows, with the Linux packages of a release. There is no native
Windows build yet. [TODO.md](TODO.md) has the plan and what works so far.

`wsl-check.ps1` installs a Linux package in a WSL2 distribution and tests it. In
PowerShell on Windows, with a package and
[check.sh](../container/check.sh) in the current directory:

```powershell
wsl --install Ubuntu-26.04 --no-launch
.\wsl-check.ps1 -Distro Ubuntu-26.04 -Package PACKAGE.deb -Tag v0.19
```

It installs the package as root in that distribution, so use one that you can
throw away. `.github/workflows/wsl.yml` does the same on GitHub's Windows machines.
