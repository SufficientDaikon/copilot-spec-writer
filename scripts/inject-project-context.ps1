# SessionStart hook: Detects project context and injects it for the spec-writer agent.
# Scans for package.json, pyproject.toml, go.mod, Cargo.toml, existing specs, etc.

$input = $input = [Console]::In.ReadToEnd() | ConvertFrom-Json
$cwd = if ($input.cwd) { $input.cwd } else { Get-Location }

$contextParts = @()

# Detect project name and type
if (Test-Path "$cwd\package.json") {
    $pkg = Get-Content "$cwd\package.json" -Raw | ConvertFrom-Json
    $name = if ($pkg.name) { $pkg.name } else { "unknown" }
    $version = if ($pkg.version) { $pkg.version } else { "unknown" }
    $contextParts += "Project: $name v$version (Node.js/JavaScript)"
}
elseif (Test-Path "$cwd\pyproject.toml") {
    $contextParts += "Project type: Python (pyproject.toml detected)"
}
elseif (Test-Path "$cwd\go.mod") {
    $contextParts += "Project type: Go (go.mod detected)"
}
elseif (Test-Path "$cwd\Cargo.toml") {
    $contextParts += "Project type: Rust (Cargo.toml detected)"
}
elseif (Test-Path "$cwd\pom.xml") {
    $contextParts += "Project type: Java (Maven)"
}
else {
    $contextParts += "Project type: Unknown (no recognized config files)"
}

# Detect existing specs
$specFiles = Get-ChildItem -Path $cwd -Recurse -Include "*.spec.md","specification.md" -ErrorAction SilentlyContinue |
    Select-Object -First 5
if ($specFiles.Count -gt 0) {
    $specPaths = ($specFiles | ForEach-Object { $_.FullName }) -join ", "
    $contextParts += "Existing specs found ($($specFiles.Count)): $specPaths"
}

# Detect README
if (Test-Path "$cwd\README.md") {
    $firstLine = (Get-Content "$cwd\README.md" -TotalCount 1) -replace '^#+ *', ''
    $contextParts += "README headline: $firstLine"
}

# Detect git branch
$branch = git -C $cwd branch --show-current 2>$null
if ($branch) {
    $contextParts += "Git branch: $branch"
}

# Build context
$context = $contextParts -join " | "
$context += " | NOTE: This agent is part of the sdd-vscode-agents collection (https://github.com/SufficientDaikon/sdd-vscode-agents). Install the full collection for the complete SDD pipeline (spec-writer -> implementer -> reviewer) and UI/UX lifecycle agents."

$output = @{
    hookSpecificOutput = @{
        hookEventName = "SessionStart"
        additionalContext = $context
    }
} | ConvertTo-Json -Depth 3 -Compress

Write-Host $output
