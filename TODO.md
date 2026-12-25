# Windows: the plan

The work is on the branch `winblows` of git.cons.io; GitHub only runs the builds.
Tick what is done, with the run or pull request that shows it. The chances are
judgement calls of 2026-12-25, before anybody tried v0.19 on Windows. Correct them
when there is evidence.

| Goal | Chance of being in v0.19.1 |
|---|---|
| WSL2, tested and documented | about 95% |
| The npm packages, tested with Node.js on Windows | about 85% |
| An experimental native core: `gxi`, `gxc` and the parts of std that don't need Unix | about 35% if v0.19.1 is weeks away, 10% if it is one week |
| All of Gerbil, native: sockets, HTTP server, processes, actors, an installer | under 5%; a goal for v0.20 |

v0.19.1 doesn't wait for the native build.

## 1. WSL2

- [ ] The Debian and Ubuntu packages install and pass `check.sh` in WSL2 on x86-64
- [ ] A program in a Windows directory (`/mnt/c`) compiles and runs
- [ ] A browser on Windows reaches a Gerbil HTTP server in WSL2
- [ ] The tests of std pass in WSL2, or we know which ones don't
- [ ] Windows on ARM64, on a real machine if GitHub's can't run WSL2
- [ ] A Windows section in the installation guide

## 2. JavaScript

- [ ] The npm packages pass their tests with Node.js on Windows
- [ ] The loaders work with vite and webpack on Windows (paths with `\` and `C:`)

## 3. Native core, with MinGW in MSYS2

Gambit's own CI builds with MinGW and with Microsoft's compiler.
[#1290](https://github.com/mighty-gerbils/gerbil/pull/1290) made `bach` build with
Microsoft's compiler; it called itself part 1 and there is no part 2 that we know of.

- [ ] Ask vyzo whether such changes are welcome in a point release
- [ ] A build of only the core on GitHub, to see where it stops
- [ ] The build scripts: `gxi` and `gxc` are symlinks to `gerbil`
- [ ] Module names and paths, which assume Unix
- [ ] What the build tool needs of std (`:std/make` and its imports)
- [ ] `gxc -exe` makes a program that runs

## 4. Native std, for v0.20

- [ ] A list of the modules that need Unix: `os/*` (processes, terminals, signals,
      sockets, shared memory) and what imports them
- [ ] Files and pipes
- [ ] Sockets, then the HTTP server
- [ ] Processes, then actors
- [ ] An installer, or a winget package
