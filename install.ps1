# Install the cue-niche-marketing skill for Claude Code and/or Codex (Windows PowerShell).
# Usage: .\install.ps1 [-Target claude|codex|both]   (default: both)
param([ValidateSet('claude','codex','both')][string]$Target = 'both')
$src = Join-Path $PSScriptRoot 'skills\cue-niche-marketing'
function Copy-Skill($dir) {
  New-Item -ItemType Directory -Force $dir | Out-Null
  $dest = Join-Path $dir 'cue-niche-marketing'
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse $src $dest
  Write-Output "Installed -> $dest"
}
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
if ($Target -in 'claude','both') { Copy-Skill (Join-Path $HOME '.claude\skills') }
if ($Target -in 'codex','both')  { Copy-Skill (Join-Path $codexHome 'skills') }
Write-Output 'Done. Restart Claude Code / Codex, then say: run the niche marketing interview'
