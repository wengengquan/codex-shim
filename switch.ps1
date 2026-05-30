param(
    [ValidateSet("mimo", "gpt")]
    [string]$Mode
)

$configPath = "$env:USERPROFILE\.codex\config.toml"
$content = Get-Content $configPath -Raw

if ($Mode -eq "mimo") {
    $content = $content -replace '(?m)^model\s*=.*', 'model = "mimo-v2-5-pro"'
    if ($content -match 'openai_base_url') {
        $content = $content -replace '(?m)^openai_base_url\s*=.*', 'openai_base_url = "http://127.0.0.1:8765/v1"'
    } else {
        $content = $content -replace '(?m)^(model\s*=.*)', "`$1`nopenai_base_url = `"http://127.0.0.1:8765/v1`""
    }
    Write-Host "Switched to MiMo v2.5 Pro (via codex-shim)"
} elseif ($Mode -eq "gpt") {
    $content = $content -replace '(?m)^model\s*=.*', 'model = "gpt-5.5"'
    $content = $content -replace '(?m)^openai_base_url\s*=.*\r?\n?', ''
    Write-Host "Switched to GPT-5.5 (direct OpenAI)"
}

[System.IO.File]::WriteAllText($configPath, $content.TrimEnd() + "`n", [System.Text.UTF8Encoding]::new($false))
