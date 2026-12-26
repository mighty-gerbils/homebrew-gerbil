# As a user has it: no MSYS2. -Gcc is the folder with gcc.exe, or empty for a PC without one.
param([string]$Root, [string]$Sums, [string]$Gcc = "")
$system = "$env:SystemRoot\System32;$env:SystemRoot;$env:SystemRoot\System32\WindowsPowerShell\v1.0"
$env:PATH = "$Root\bin;" + $(if ($Gcc) { "$Gcc;" }) + $system
Remove-Item Env:MSYSTEM -ErrorAction SilentlyContinue
$script:failed = 0
function T([string]$name, [string]$want, [scriptblock]$run) {
  $text = (& $run 2>&1 | Out-String).Trim(); $code = $LASTEXITCODE
  if ($code -eq 0 -and $text.Contains($want)) { "ok      $name" }
  else { "FAILED  $name (status $code)"; $script:failed++ }
  $lines = @($text -split "`r?`n" | Where-Object { $_.Trim() })
  if ($lines.Count -gt 40) { $lines = $lines[0..19] + '...' + $lines[-10..-1] }
  $lines | ForEach-Object { "        $_" }
}
# On C:, which has short names; the drive of the runner has none
$dir = "C:\a user\t$([guid]::NewGuid().ToString('N').Substring(0,6))"
New-Item -ItemType Directory $dir | Out-Null; Set-Location $dir
"PATH=$env:PATH"; "gcc: $((Get-Command gcc -ErrorAction SilentlyContinue).Source)"
# Scripts, because Windows PowerShell and pwsh quote arguments in different ways
[IO.File]::WriteAllText("$dir\a.ss", '(displayln (map (cut * <> 2) [1 2 3]) " " (expt 2 100))')
[IO.File]::WriteAllText("$dir\gerbil.pkg", '(package: demo)')
[IO.File]::WriteAllText("$dir\hello.ss", '(export main fact) (def (fact n) (if (= n 0) 1 (* n (fact (- n 1))))) (def (main . args) (displayln "hello " args " " (fact 20)))')
[IO.File]::WriteAllText("$dir\use.ss", '(import :demo/hello) (displayln "ten: " (fact 10))')
# Each file must be what was packed: a short name may hide another file.
$bad = 0; $count = 0
foreach ($line in [IO.File]::ReadAllLines($Sums)) {
  $sum, $file = $line -split '  ', 2; $count++
  if ((Get-FileHash -LiteralPath (Join-Path (Split-Path $Root) $file)).Hash -ne $sum) { "        differs: $file"; $bad++ }
}
if ($bad) { "FAILED  $bad of $count files differ"; $script:failed++ } else { "ok      all $count files are as packed" }
T "gerbil version" "Gerbil v" { gerbil -v }
T "gxi evaluates an expression" "42" { gxi -e "(displayln (* 6 7))" }
T "gxi runs a script" "(2 4 6) 1267650600228229401496703205376" { gxi a.ss }
T "gxi reads from a pipe" "45" { "(displayln (* 9 5))" | gxi - }
T "gxi returns the exit status" "" { gxi -e "(exit 3)"; if ($LASTEXITCODE -eq 3) { $global:LASTEXITCODE = 0 } else { $global:LASTEXITCODE = 99 } }
[IO.File]::WriteAllText("$dir\std.ss", @'
(import :std/format :std/encoding/json :std/encoding/zlib :std/iter :std/time/date :std/db/interface :std/db/db :std/db/sqlite)
(displayln "json " (json->string (string->json "{\"a\": [1, 2.5, null]}")))
(displayln "zlib " (utf8->string (uncompress (compress (string->utf8 "squeezed")))))
(def db (new-db (sqlite-open ":memory:")))
(displayln "sqlite " (for/collect (x (db.query "select 6 * 7" [])) x))
(printf "format %05d %s\n" 42 (iota 3))
'@)
T "gxi uses :std" "format 00042 (0 1 2)" { gxi std.ss }
T "gxrun shows its help" "run a compiled Gerbil module" { gxrun --help }
T "the REPL has :std/interactive" "42" { "(import :std/interactive) (* 6 7)" | gxi }
T "gxc shows its help" "compile an executable" { gxc -h }
if ($Gcc) {
  $env:GERBIL_LOADPATH = "$dir\lib"
  T "gxc compiles a module" "" { gxc -d lib hello.ss }
  Get-ChildItem -Recurse lib | ForEach-Object { "        $($_.FullName.Substring($dir.Length)) $($_.Length)" }
  T "gxi loads the compiled module" "ten: 3628800" { gxi use.ss }
  T "gxrun runs the compiled module" "hello (a b c)" { gxrun demo/hello a "b c" }
  # The names of these files are like the short names that Windows gives
  [IO.File]::WriteAllText("$dir\shapesandmore.ss", '(export #t) (defstruct other (a)) (begin-syntax (def (g x) x)) (defsyntax (m2 stx) (syntax-case stx () ((_ x) (g #''x))))')
  [IO.File]::WriteAllText("$dir\shapes.ss", '(export #t) (defstruct point (x y)) (def (sum (p : point)) (+ p.x p.y)) (begin-syntax (def (twice x) [#''begin x x])) (defsyntax (do-twice stx) (syntax-case stx () ((_ x) (twice #''x))))')
  [IO.File]::WriteAllText("$dir\use2.ss", '(import :demo/shapesandmore :demo/shapes) (do-twice (display "again ")) (displayln (sum (make-point 3 4)) (other-a (make-other (m2 5))))')
  T "gxc compiles modules with syntax and types" "" { gxc -d lib shapesandmore.ss shapes.ss }
  T "gxc compiles them again" "" { gxc -d lib shapesandmore.ss shapes.ss }
  cmd /c "dir /x lib\demo" | ForEach-Object { "        $_" }
  T "gxi uses them" "again again 75" { gxi use2.ss }
  [IO.File]::WriteAllText("$dir\native.ss", '(import :demo/shapesandmore :demo/shapes) (def files (map cdr (filter (lambda (m) (string-prefix? "demo/" (car m))) (list-modules)))) (displayln files) (displayln (if (and (pair? files) (andmap (lambda (f) (string-prefix? ".o" (path-extension f))) files)) "all native" "NOT NATIVE"))')
  T "and they are native code" "all native" { gxi native.ss }
  [IO.File]::WriteAllText("$dir\bad.ss", '(import :std/ffi) (C-ffi-macrology) (C-include "<no-such-file.h>")')
  T "gxc fails when the C compiler does" "no-such-file" { gxc -d lib bad.ss; $global:LASTEXITCODE = [int]($LASTEXITCODE -eq 0) }
  [IO.File]::WriteAllText("$dir\prog.ss", '(import :std/format :std/encoding/json) (export main) (def (main . args) (printf "%s %05d\n" (json->string [1 2 args]) 42))')
  T "gxc makes a program with :std" "" { gxc -d lib -exe -o prog.exe prog.ss }
  T "that program runs" "00042" { .\prog.exe x }
  T "gxc makes a program" "" { gxc -d lib -exe -o hello.exe hello.ss }
  T "the program runs" "hello (a b c)" { .\hello.exe a "b c" }
  $env:PATH = $system
  T "the program runs without Gerbil and gcc" "2432902008176640000" { .\hello.exe }
}
"$script:failed failed"; exit $script:failed
