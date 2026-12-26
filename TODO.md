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

- [x] The Debian 13 and Ubuntu 26.04 packages of v0.19 install and pass `check.sh` in
      WSL2 on x86-64: [run 51863642053](https://github.com/mighty-gerbils/homebrew-gerbil/actions/runs/51863642053)
- [x] A program in a Windows directory (`/mnt/d`) compiles and runs: the same run
- [ ] `gxc -exe` in a path with a space, which Windows has many of. It fails on
      every system: `gsc-cc-options` in `src/gerbil/compiler/driver.ss` gives the C
      compiler `-I` and the path without quotes. Fixed in
      [#1763](https://git.cons.io/mighty-gerbils/gerbil/pulls/1763), which is open, not merged
- [x] A browser on Windows reaches a Gerbil HTTP server in WSL2: Edge and `curl.exe`,
      at `localhost`, in [run 51914020343](https://github.com/mighty-gerbils/homebrew-gerbil/actions/runs/51914020343)
- [x] The tests of std pass in WSL2: all 257 files with the package for Ubuntu 26.04, in
      [run 51914020297](https://github.com/mighty-gerbils/homebrew-gerbil/actions/runs/51914020297)
- [ ] `std/ensemble/svc/sys/loader-test.ss` failed once in WSL2, with "Cannot re-enter
      unwind protected block", in [run 51909703576](https://github.com/mighty-gerbils/homebrew-gerbil/actions/runs/51909703576), and passed in the next
- [ ] Windows on ARM64, on a real machine: GitHub's can't run WSL2. It needs nested
      virtualization, which the ARM64 sizes of Azure don't have, according to
      [a change of the images](https://github.com/actions/runner-images/pull/14444) for
      [this issue](https://github.com/actions/runner-images/issues/14076)
- [x] A Windows section in the installation guide: `src/guide/windows.md`

## 2. JavaScript

- [ ] Gambit's JavaScript loses the last line of output in Node.js if it doesn't end
      with a newline; seen on macOS and in WSL2, so it isn't Windows
- [x] The published `gambit-scheme` and `gerbil-scheme` start and evaluate code with Node.js
      on Windows, x86-64 and ARM64: [run 51914020429](https://github.com/mighty-gerbils/homebrew-gerbil/actions/runs/51914020429)
- [ ] Their own tests, with Node.js on Windows
- [ ] The loaders work with vite and webpack on Windows. `gerbil-loader` 0.1.0 doesn't find
      files with a path such as `D:\a.ss`: the same run. With a fix, which isn't merged or
      published, it works, and so does `gambit-loader` 0.2.0 as it is:
      [run 51911063198](https://github.com/mighty-gerbils/homebrew-gerbil/actions/runs/51911063198)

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
