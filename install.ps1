$ErrorActionPreference = "Stop"

Write-Host "Installing pi and CLI tools..."
npm install -g @earendil-works/pi-coding-agent
npm install -g firecrawl-cli

$agentDir = Join-Path $HOME ".pi\agent"
$extensionsDir = Join-Path $agentDir "extensions"
New-Item -ItemType Directory -Force $agentDir | Out-Null
New-Item -ItemType Directory -Force $extensionsDir | Out-Null

Write-Host "Installing pi settings..."
Copy-Item ".\pi-settings.json" (Join-Path $agentDir "settings.json") -Force

if (Test-Path ".\extensions") {
  Write-Host "Installing local extensions..."
  Copy-Item ".\extensions\*" $extensionsDir -Recurse -Force
}

if (Test-Path ".\packages.txt") {
  Write-Host "Installing pi packages..."
  Get-Content ".\packages.txt" | ForEach-Object {
    $line = $_.Trim()
    if ($line -and -not $line.StartsWith("#")) {
      pi install $line
    }
  }
}

if (Test-Path ".\skills.txt") {
  Write-Host "Installing skills..."
  Get-Content ".\skills.txt" | ForEach-Object {
    $line = $_.Trim()
    if ($line -and -not $line.StartsWith("#")) {
      Invoke-Expression "npx skills add $line -g --agent pi -y"
    }
  }
}

Write-Host ""
Write-Host "Done. Start pi with: pi"
Write-Host "Then authenticate inside pi with: /login"
