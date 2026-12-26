# Gerbil on Windows

Gerbil runs on Windows in [WSL2](https://learn.microsoft.com/windows/wsl/), which
is Linux inside Windows, with the Linux packages of a release: v0.19 is tested with
Debian 13 and Ubuntu 26.04 on x86-64. There is no native Windows build yet. [TODO.md](TODO.md) has the plan and what works so far.

`wsl-check.ps1` installs a Linux package in a WSL2 distribution and tests it. In
PowerShell on Windows, with a package and
[check.sh](../container/check.sh) in the directory of the script:

```powershell
wsl --install Ubuntu-26.04 --no-launch
.\wsl-check.ps1 -Distro Ubuntu-26.04 -Package PACKAGE.deb -Tag v0.19
```

It installs the package as root in that distribution, so use one that you can
throw away. It also needs Edge, to open a page of a Gerbil server.

| Script | What it does |
|---|---|
| `wsl-check.ps1` | installs a package in WSL2, compiles programs, and opens a page of a Gerbil HTTP server with `curl.exe` and Edge |
| `wsl-std.ps1` | runs a part of the tests of std in WSL2, with the package and the source tarball |
| `std-check.sh` | the same on Linux; `wsl-std.ps1` runs it in WSL2 |
| `std-compare.sh` | lists the tests that fail only in WSL2, only on Linux, or on both |
| `npm-check.mjs` | uses the published npm packages with Node.js and pnpm on Windows itself, also with vite and webpack |

## On GitHub

`.github/workflows` runs all of this on GitHub's Windows machines. A push to the
branch `windows/TAG` of
[the mirror of the tap](https://github.com/mighty-gerbils/homebrew-gerbil) starts it,
for the release TAG, such as `windows/v0.19`. The branch has the contents of this
directory at its top, and `check.sh`. `std.yml` takes the package and the sources from the
release page; `wsl.yml` takes the packages from the build in its `PACKAGES_RUN`.
