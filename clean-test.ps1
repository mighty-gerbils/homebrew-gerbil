# As a user has it: no MSYS2. -Gcc is the folder with gcc.exe, or empty for a PC without one.
param([string]$Root, [string]$Gcc = "")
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
$dir = "$env:RUNNER_TEMP\a user\t$([guid]::NewGuid().ToString('N').Substring(0,6))"
New-Item -ItemType Directory $dir | Out-Null; Set-Location $dir
"PATH=$env:PATH"; "gcc: $((Get-Command gcc -ErrorAction SilentlyContinue).Source)"
# Scripts, because Windows PowerShell and pwsh quote arguments in different ways
[IO.File]::WriteAllText("$dir\a.ss", '(displayln (map (cut * <> 2) [1 2 3]) " " (expt 2 100))')
[IO.File]::WriteAllText("$dir\gerbil.pkg", '(package: demo)')
[IO.File]::WriteAllText("$dir\hello.ss", '(export main fact) (def (fact n) (if (= n 0) 1 (* n (fact (- n 1))))) (def (main . args) (displayln "hello " args " " (fact 20)))')
[IO.File]::WriteAllText("$dir\use.ss", '(import :demo/hello) (displayln "ten: " (fact 10))')
T "gerbil version" "Gerbil v" { gerbil -v }
T "gxi evaluates an expression" "42" { gxi -e "(displayln (* 6 7))" }
T "gxi runs a script" "(2 4 6) 1267650600228229401496703205376" { gxi a.ss }
T "gxi reads from a pipe" "45" { "(displayln (* 9 5))" | gxi - }
T "gxi returns the exit status" "" { gxi -e "(exit 3)"; if ($LASTEXITCODE -eq 3) { $global:LASTEXITCODE = 0 } else { $global:LASTEXITCODE = 99 } }
T "gxc shows its help" "compile an executable" { gxc -h }
if ($Gcc) {
  $env:GERBIL_LOADPATH = "$dir\lib"
  T "gxc compiles a module" "" { gxc -d lib hello.ss }
  Get-ChildItem -Recurse lib | ForEach-Object { "        $($_.FullName.Substring($dir.Length)) $($_.Length)" }
  T "gxi loads the compiled module" "ten: 3628800" { gxi use.ss }
  T "the module is native code" ".o1" { gxi -e "(import :demo/hello)" -e "(displayln (hash-get __modules ""demo/hello""))" }
  T "gxc makes a program" "" { gxc -d lib -exe -o hello.exe hello.ss }
  T "the program runs" "hello (a b c)" { .\hello.exe a "b c" }
  $env:PATH = $system
  T "the program runs without Gerbil and gcc" "2432902008176640000" { .\hello.exe }
}
"$script:failed failed"; exit $script:failed
