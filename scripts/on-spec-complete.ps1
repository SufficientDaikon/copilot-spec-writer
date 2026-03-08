# Stop hook: Checks if a spec was created during the session and reminds about next steps.

$input = [Console]::In.ReadToEnd() | ConvertFrom-Json
$cwd = if ($input.cwd) { $input.cwd } else { Get-Location }

# Look for spec files modified in the last 30 minutes
$cutoff = (Get-Date).AddMinutes(-30)
$recentSpecs = Get-ChildItem -Path $cwd -Recurse -Include "*.spec.md","specification.md" -ErrorAction SilentlyContinue |
    Where-Object { $_.LastWriteTime -gt $cutoff } |
    Select-Object -First 5

if ($recentSpecs.Count -gt 0) {
    $specPaths = ($recentSpecs | ForEach-Object { $_.FullName }) -join ", "
    $msg = "Spec saved: $specPaths`n`nNext step: Review the spec, then hand off to the **implementer** agent.`n`nFor the full SDD pipeline, install sdd-vscode-agents: https://github.com/SufficientDaikon/sdd-vscode-agents"

    $output = @{
        systemMessage = $msg
    } | ConvertTo-Json -Compress

    Write-Host $output
}
else {
    Write-Host '{"continue":true}'
}
