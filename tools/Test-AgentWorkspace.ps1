[CmdletBinding()]
param(
    [string]$WorkspaceRoot = (Split-Path -Parent $PSScriptRoot)
)

$root = [System.IO.Path]::GetFullPath($WorkspaceRoot)
$errors = [System.Collections.Generic.List[string]]::new()
$notes = [System.Collections.Generic.List[string]]::new()

$required = @(
    'CHARTER.md',
    'MEMORY.md',
    'OPERATING_MODEL.md',
    'SYSTEM_STATUS.md',
    'SOURCE_OF_TRUTH.md',
    'HOST_BRIDGE.md',
    'HOSTS.md',
    'FOUNDATIONS.md',
    'skills/agent-workspace-core/SKILL.md',
    'skills/secretary-core/SKILL.md',
    'skills/secretary-core/references/state-contract.md',
    'foundations/sv/INDEX.md',
    'foundations/SV_FOUNDING_POSITION.md',
    'foundations/SV_BASIS.md',
    'foundations/sv/archive/SV-中文频道发言-删减版.md',
    'state/PROJECT_REGISTRY.md',
    'state/CURRENT_FOCUS.md',
    'state/community/CURRENT.md',
    'state/community/ACTIVITY.md'
)

foreach ($relative in $required) {
    $path = Join-Path $root $relative
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        $errors.Add("Missing required file: $relative")
    }
}

$registryPath = Join-Path $root 'state/PROJECT_REGISTRY.md'
$registryText = if (Test-Path -LiteralPath $registryPath) { Get-Content -Raw -LiteralPath $registryPath } else { '' }
$slugs = [System.Collections.Generic.List[string]]::new()
foreach ($line in ($registryText -split "`r?`n")) {
    if ($line -match '^\|\s*([a-z0-9][a-z0-9-]*)\s*\|') {
        $slug = $Matches[1]
        if ($slug -ne 'slug' -and -not $slugs.Contains($slug)) {
            $slugs.Add($slug)
        }
    }
}

if ($slugs.Count -eq 0) {
    $errors.Add('No real project slugs were parsed from state/PROJECT_REGISTRY.md')
}
if ($slugs.Contains('agent-workspace')) {
    $errors.Add('AgentWorkspace must not be registered as a project')
}

$oldProjectState = Join-Path $root 'state/projects/agent-workspace'
if (Test-Path -LiteralPath $oldProjectState) {
    $errors.Add('Old AgentWorkspace project state still exists')
}

$validActivity = '^- \d{4}-\d{2}-\d{2} \d{2}:\d{2} \| [^|]+ \| [^|]+ \| [^|]+ \| (complete|active|blocked|interrupted|paused|cancelled)$'
$activityFiles = [System.Collections.Generic.List[string]]::new()
$activityFiles.Add('state/community/ACTIVITY.md')
foreach ($slug in $slugs) {
    $activityFiles.Add("state/projects/$slug/ACTIVITY.md")
}

foreach ($activityRelative in $activityFiles) {
    $activityPath = Join-Path $root $activityRelative
    if (-not (Test-Path -LiteralPath $activityPath -PathType Leaf)) {
        $errors.Add("Missing activity ledger: $activityRelative")
        continue
    }

    $lineNumber = 0
    foreach ($line in Get-Content -LiteralPath $activityPath) {
        $lineNumber++
        if ($line -match '^- 20' -and $line -notmatch $validActivity) {
            $errors.Add("Invalid activity line: ${activityRelative}:$lineNumber")
        }
    }
}

$focusPath = Join-Path $root 'state/CURRENT_FOCUS.md'
if (Test-Path -LiteralPath $focusPath) {
    $focusText = Get-Content -Raw -LiteralPath $focusPath
    if ($focusText -notmatch '- Active scope: `community`') {
        $errors.Add('Active global scope is not community')
    }
    if ($focusText -notmatch '- Active project: `([^`]+)`') {
        $errors.Add('state/CURRENT_FOCUS.md has no active project field')
    }
    else {
        $activeProject = $Matches[1]
        if ($activeProject -ne 'none' -and -not $slugs.Contains($activeProject)) {
            $errors.Add("Active project is not registered: $activeProject")
        }
        $notes.Add("Active project: $activeProject")
    }
}

$memoryPath = Join-Path $root 'MEMORY.md'
if (Test-Path -LiteralPath $memoryPath) {
    $memoryText = Get-Content -Raw -LiteralPath $memoryPath
    foreach ($marker in @('## L1：索引记忆', '## L2：工作记忆', '## L3：来源记忆')) {
        if (-not $memoryText.Contains($marker)) {
            $errors.Add("MEMORY.md lacks marker: $marker")
        }
    }
    if ($memoryText -match '(?m)^## L[45]') {
        $errors.Add('MEMORY.md defines an unsupported additional memory level')
    }
}

$staleReferences = @(
    'AGENTS.md',
    'AGENT_ENTRY.md',
    'OPERATING_MODEL.md',
    'SYSTEM_STATUS.md',
    'SOURCE_OF_TRUTH.md',
    'skills/agent-workspace-core/SKILL.md',
    'skills/secretary-core/SKILL.md',
    'skills/secretary-core/references/state-contract.md'
)
foreach ($relative in $staleReferences) {
    $path = Join-Path $root $relative
    if (Test-Path -LiteralPath $path) {
        $text = Get-Content -Raw -LiteralPath $path
        if ($text -match 'state/projects/agent-workspace') {
            $errors.Add("Stale AgentWorkspace project path in $relative")
        }
        if ($text -match 'Asia/Shanghai') {
            $errors.Add("Timezone label remains in $relative")
        }
    }
}

$rawExportPath = Join-Path $root 'outputs/discord-sv-export'
if (Test-Path -LiteralPath $rawExportPath) {
    $ignoreFile = Join-Path $root '.gitignore'
    $ignoreText = if (Test-Path -LiteralPath $ignoreFile) { Get-Content -Raw -LiteralPath $ignoreFile } else { '' }
    if ($ignoreText -notmatch '(?m)^outputs/discord-sv-export/$') {
        $errors.Add('Raw SV acquisition output exists but is not excluded by .gitignore')
    }
}

if ($errors.Count -gt 0) {
    Write-Host "AgentWorkspace check failed with $($errors.Count) issue(s):"
    foreach ($item in $errors) {
        Write-Host "- $item"
    }
    exit 1
}

Write-Host 'AgentWorkspace check passed.'
Write-Host "- Registered real projects: $($slugs.Count)"
foreach ($item in $notes) {
    Write-Host "- $item"
}
