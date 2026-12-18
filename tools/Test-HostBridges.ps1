[CmdletBinding()]
param(
    [string]$WorkspaceRoot = (Split-Path -Parent $PSScriptRoot)
)

$root = [System.IO.Path]::GetFullPath($WorkspaceRoot)
$userRoot = [Environment]::GetFolderPath('UserProfile')
$errors = [System.Collections.Generic.List[string]]::new()
$notes = [System.Collections.Generic.List[string]]::new()

if ([string]::IsNullOrWhiteSpace($userRoot)) {
    Write-Host 'Host bridge check skipped: no local user profile is available.'
    exit 0
}

$instructionFiles = @(
    (Join-Path $userRoot '.codex/AGENTS.md'),
    (Join-Path $userRoot '.gemini/GEMINI.md'),
    (Join-Path $userRoot '.claude/CLAUDE.md')
)

foreach ($path in $instructionFiles) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        $errors.Add("Missing host instruction bridge: $path")
        continue
    }
    $text = Get-Content -Raw -LiteralPath $path
    if (-not $text.Contains('E:/Projects/AgentWorkspace/CHARTER.md')) {
        $errors.Add("Host instruction does not point to the charter: $path")
    }
}

$skillRoots = @(
    (Join-Path $userRoot '.agents/skills'),
    (Join-Path $userRoot '.claude/skills'),
    (Join-Path $userRoot '.workbuddy/skills'),
    (Join-Path $userRoot '.workbuddy-ai/skills'),
    (Join-Path $userRoot '.codebuddy/skills'),
    (Join-Path $userRoot '.grok/skills'),
    (Join-Path $userRoot '.gemini/config/skills')
)

foreach ($skillRoot in $skillRoots) {
    if (-not (Test-Path -LiteralPath $skillRoot -PathType Container)) {
        $notes.Add("Skill root not present: $skillRoot")
        continue
    }
    foreach ($skill in @('agent-workspace-core', 'secretary-core')) {
        $linkPath = Join-Path $skillRoot $skill
        $target = Join-Path $root "skills/$skill"
        if (-not (Test-Path -LiteralPath $linkPath -PathType Container)) {
            $errors.Add("Missing Skill bridge: $linkPath")
            continue
        }
        $item = Get-Item -LiteralPath $linkPath
        if ($item.LinkType -ne 'Junction') {
            $errors.Add("Skill bridge is not a junction: $linkPath")
            continue
        }
        $resolved = [System.IO.Path]::GetFullPath(@($item.Target)[0]).TrimEnd('\')
        $expected = (Resolve-Path -LiteralPath $target).Path.TrimEnd('\')
        if ($resolved -ne $expected) {
            $errors.Add("Skill bridge target mismatch: $linkPath")
        }
    }
}

if ($errors.Count -gt 0) {
    Write-Host "Host bridge check failed with $($errors.Count) issue(s):"
    foreach ($item in $errors) {
        Write-Host "- $item"
    }
    exit 1
}

Write-Host 'Host bridge check passed.'
foreach ($item in $notes) {
    Write-Host "- $item"
}
