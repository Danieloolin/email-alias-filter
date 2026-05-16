param(
  [ValidateSet("codex", "openclaw", "hermes")]
  [string]$Agent = "codex",
  [string]$Source = ""
)

$ErrorActionPreference = "Stop"

function Copy-Skill {
  param(
    [string]$From,
    [string]$To
  )

  if (Test-Path -LiteralPath $To) {
    Remove-Item -LiteralPath $To -Recurse -Force
  }

  New-Item -ItemType Directory -Path (Split-Path -Parent $To) -Force | Out-Null
  Copy-Item -LiteralPath $From -Destination $To -Recurse -Force
}

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$tempRoot = $null

if ($Source -and (Test-Path -LiteralPath $Source)) {
  $repoRoot = (Resolve-Path -LiteralPath $Source).Path
}

if ($Source -and ($Source -match "^https?://")) {
  $tempRoot = Join-Path $env:TEMP ("email-alias-filter-" + [guid]::NewGuid().ToString("N"))
  git clone --depth 1 $Source $tempRoot | Out-Null
  $repoRoot = $tempRoot
}

switch ($Agent) {
  "codex" {
    $from = Join-Path $repoRoot "email-alias-filter"
    $to = Join-Path $HOME ".codex\skills\email-alias-filter"
  }
  "openclaw" {
    $from = Join-Path $repoRoot "openclaw\email_alias_filter"
    $to = Join-Path $HOME ".openclaw\skills\email_alias_filter"
  }
  "hermes" {
    $from = Join-Path $repoRoot "skills\email-alias-filter"
    $to = Join-Path $HOME ".hermes\skills\email-alias-filter"
  }
}

if (-not (Test-Path -LiteralPath $from)) {
  throw "Skill source not found: $from"
}

Copy-Skill -From $from -To $to

if ($tempRoot -and (Test-Path -LiteralPath $tempRoot)) {
  Remove-Item -LiteralPath $tempRoot -Recurse -Force
}

Write-Host "Installed Email Alias Filter for $Agent at $to"
