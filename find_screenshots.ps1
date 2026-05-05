# Find recent Android emulator screenshots

Write-Host "========================================"
Write-Host "Searching for recent screenshots..."
Write-Host "========================================"
Write-Host ""

# Search locations
$searchPaths = @(
    "$env:USERPROFILE\Pictures",
    "$env:USERPROFILE\Desktop",
    "$env:LOCALAPPDATA\Android\Sdk\platform-tools"
)

$allScreenshots = @()

foreach ($path in $searchPaths) {
    if (Test-Path $path) {
        Write-Host "Searching: $path"
        $files = Get-ChildItem -Path $path -Filter "*.png" -Recurse -ErrorAction SilentlyContinue | 
            Where-Object { $_.LastWriteTime -gt (Get-Date).AddHours(-24) } |
            Sort-Object LastWriteTime -Descending
        
        if ($files) {
            $allScreenshots += $files
            Write-Host "  Found $($files.Count) screenshot(s)"
        }
    }
}

Write-Host ""
Write-Host "========================================"
Write-Host "Recent screenshots (showing up to 10):"
Write-Host "========================================"
Write-Host ""

if ($allScreenshots.Count -gt 0) {
    $allScreenshots | Select-Object -First 10 | ForEach-Object {
        Write-Host "File: $($_.FullName)"
        Write-Host "Time: $($_.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))"
        Write-Host "Size: $([math]::Round($_.Length / 1KB, 2)) KB"
        Write-Host "---"
    }
} else {
    Write-Host "No screenshots found in the last 24 hours"
    Write-Host ""
    Write-Host "Common screenshot locations:"
    Write-Host "  1. $env:USERPROFILE\Pictures"
    Write-Host "  2. $env:USERPROFILE\Desktop"
    Write-Host "  3. $env:LOCALAPPDATA\Android\Sdk\platform-tools"
}

Write-Host ""
Write-Host "========================================"
Write-Host "To open Pictures folder, run:"
Write-Host "  explorer $env:USERPROFILE\Pictures"
Write-Host ""
