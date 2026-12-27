$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillSrc = Join-Path $ScriptDir "skills\ideaform"

$Targets = @(
    "$HOME\.agents\skills\ideaform",
    "$HOME\.claude\skills\ideaform",
    "$HOME\.cursor\skills\ideaform",
    "$HOME\.codeium\windsurf\skills\ideaform"
)

foreach ($Target in $Targets) {
    New-Item -ItemType Directory -Force -Path $Target | Out-Null
    Copy-Item -Path "$SkillSrc\*" -Destination $Target -Recurse -Force
    Write-Host "Installed to $Target"
}

Write-Host "Done! IdeaForm is now globally available across Claude Code, Cursor, Codex, Antigravity, Gemini CLI, and Windsurf."
