# Makes the English discs from your Japanese disc files. Your own files are not changed.
# Usage:  powershell -ExecutionPolicy Bypass -File apply.ps1 -Source "D:\games\Rampo"  [-Out "folder for the English discs"]
# Source holds the .cue and .bin files of one or both discs: one .bin per disc, or one .bin per track.
param([Parameter(Mandatory)][string]$Source,[string]$Out)
$ErrorActionPreference='Stop'
$size=@{1=514010784;2=650090448}
$jp=@{1='7ef358c20dbf9582e767bd534b7e56287852248720193dbff291947a56731689';2='565bc8448cf1e396f62dfdbb4348454e0d5606c54d0bcc90a1136a98078f40b6'}
$en=@{1='687676fc0fcc3f5712b670253014f6b9d487f37837d41ff1e29e17cc7b1e97d0';2='9645e864a56c5081f5c2244293a6f53884b745e3ba372a688035c6625f32edaa'}
$x=@('xdelta3.exe','xdelta.exe') | ForEach-Object { Join-Path $PSScriptRoot $_ } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if(-not $x){ $c=Get-Command xdelta3 -ErrorAction SilentlyContinue; if($c){ $x=$c.Source } else { throw 'Put xdelta3.exe next to apply.ps1 first.' } }
if(-not $Out){ $Out=Join-Path $PSScriptRoot 'English' }
$cues=@(Get-ChildItem -LiteralPath $Source -Filter *.cue -File -Recurse); if(-not $cues){ throw "No .cue file found in $Source." }
New-Item -ItemType Directory -Path $Out -Force | Out-Null; $done=@{}
foreach($cue in $cues){
  $files=@([regex]::Matches([IO.File]::ReadAllText($cue.FullName),'(?im)^\s*FILE\s+"([^"]+)"') | ForEach-Object { Join-Path $cue.DirectoryName ([IO.Path]::GetFileName($_.Groups[1].Value)) } | Select-Object -Unique)
  if(-not $files -or @($files | Where-Object { -not (Test-Path -LiteralPath $_) })){ continue }
  $len=[long]($files | ForEach-Object { (Get-Item -LiteralPath $_).Length } | Measure-Object -Sum).Sum
  $d=@(1,2 | Where-Object { $size[$_] -eq $len -and -not $done[$_] })[0]
  if(-not $d){ Write-Warning "$($cue.Name): size does not match a Japanese Rampo disc."; continue }
  $src=$files[0]; $tmp=$null; $dst=Join-Path $Out "Rampo_Disc${d}_EN.bin"
  try {
    if($files.Count -gt 1){
      # one .bin per track: join them into one temporary file
      $tmp=Join-Path $Out "disc$d.jp.tmp"; $o=[IO.File]::Create($tmp)
      try { foreach($f in $files){ $i=[IO.File]::OpenRead($f); try { $i.CopyTo($o,4194304) } finally { $i.Close() } } } finally { $o.Close() }
      $src=$tmp
    }
    if((Get-FileHash -LiteralPath $src -Algorithm SHA256).Hash -ne $jp[$d]){ Write-Warning "$($cue.Name): not a matching Japanese disc (see the checksums in the README)."; continue }
    & $x -d -f -B 700000000 -s $src (Join-Path $PSScriptRoot "Rampo-EN-v1.1-Disc$d.xdelta") $dst
    if($LASTEXITCODE){ throw "Disc ${d}: patching failed." }
    if((Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash -ne $en[$d]){ throw "Disc ${d}: the result is not right." }
  } finally { if($tmp -and (Test-Path -LiteralPath $tmp)){ Remove-Item -LiteralPath $tmp } }
  Copy-Item -LiteralPath (Join-Path $PSScriptRoot "Rampo_Disc${d}_EN.cue") -Destination $Out -Force
  Write-Host "Disc $d OK: $(Join-Path $Out "Rampo_Disc${d}_EN.cue")"; $done[$d]=$true
}
if(-not $done.Count){ throw 'Nothing was patched.' }
if($done.Count -lt 2){ Write-Warning 'Only one disc was patched. Play with both English discs: disc 1 holds the subtitles for some of disc 2.' }
