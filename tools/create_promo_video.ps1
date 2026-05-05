# Memory Master Promotional Video Asset Organizer
# This script helps organize screenshots, videos, and other assets for video creation

param(
    [string]$Action = "organize",
    [string]$SourcePath = "",
    [string]$OutputPath = "promo_assets"
)

Write-Host "========================================"
Write-Host "Memory Master Promotional Asset Organizer"
Write-Host "========================================"
Write-Host ""

# Function to create directory structure
function Create-DirectoryStructure {
    param([string]$BasePath)
    
    $directories = @(
        "$BasePath\screenshots",
        "$BasePath\screenshots\gameplay",
        "$BasePath\screenshots\thumbnails",
        "$BasePath\screenshots\raw",
        "$BasePath\videos",
        "$BasePath\videos\raw",
        "$BasePath\videos\edited",
        "$BasePath\videos\exports",
        "$BasePath\videos\youtube",
        "$BasePath\videos\tiktok",
        "$BasePath\audio",
        "$BasePath\audio\music",
        "$BasePath\audio\sound_effects",
        "$BasePath\graphics",
        "$BasePath\graphics\thumbnails",
        "$BasePath\graphics\overlays",
        "$BasePath\exports"
    )
    
    foreach ($dir in $directories) {
        if (-not (Test-Path $dir)) {
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
            Write-Host "Created: $dir"
        }
    }
    
    Write-Host ""
    Write-Host "Directory structure created successfully!"
}

# Function to organize files by type
function Organize-Files {
    param(
        [string]$SourcePath,
        [string]$OutputPath
    )
    
    if (-not (Test-Path $SourcePath)) {
        Write-Host "Error: Source path does not exist: $SourcePath"
        return
    }
    
    Write-Host "Organizing files from: $SourcePath"
    Write-Host "Output directory: $OutputPath"
    Write-Host ""
    
    # Create directory structure
    Create-DirectoryStructure -BasePath $OutputPath
    
    # Get all files
    $files = Get-ChildItem -Path $SourcePath -File -Recurse
    
    $organized = 0
    $skipped = 0
    
    foreach ($file in $files) {
        $extension = $file.Extension.ToLower()
        $destination = ""
        
        # Categorize by extension
        switch ($extension) {
            { $_ -in @(".png", ".jpg", ".jpeg", ".gif", ".bmp") } {
                # Check if it's a screenshot or thumbnail
                if ($file.Name -match "thumbnail|thumb") {
                    $destination = "$OutputPath\screenshots\thumbnails\$($file.Name)"
                } elseif ($file.Name -match "gameplay|level|game") {
                    $destination = "$OutputPath\screenshots\gameplay\$($file.Name)"
                } else {
                    $destination = "$OutputPath\screenshots\raw\$($file.Name)"
                }
            }
            { $_ -in @(".mp4", ".mov", ".avi", ".mkv", ".webm") } {
                # Check if it's edited or raw
                if ($file.Name -match "edited|final|export") {
                    if ($file.Name -match "youtube|yt") {
                        $destination = "$OutputPath\videos\youtube\$($file.Name)"
                    } elseif ($file.Name -match "tiktok|tt") {
                        $destination = "$OutputPath\videos\tiktok\$($file.Name)"
                    } else {
                        $destination = "$OutputPath\videos\edited\$($file.Name)"
                    }
                } else {
                    $destination = "$OutputPath\videos\raw\$($file.Name)"
                }
            }
            { $_ -in @(".mp3", ".wav", ".ogg", ".m4a", ".aac") } {
                # Check if it's music or sound effect
                if ($file.Name -match "music|bgm|background") {
                    $destination = "$OutputPath\audio\music\$($file.Name)"
                } else {
                    $destination = "$OutputPath\audio\sound_effects\$($file.Name)"
                }
            }
            { $_ -in @(".psd", ".xcf", ".ai", ".svg") } {
                $destination = "$OutputPath\graphics\$($file.Name)"
            }
            default {
                $destination = "$OutputPath\$($file.Name)"
            }
        }
        
        # Copy file if destination is different
        if ($file.FullName -ne $destination) {
            try {
                # Create destination directory if it doesn't exist
                $destDir = Split-Path $destination -Parent
                if (-not (Test-Path $destDir)) {
                    New-Item -ItemType Directory -Path $destDir -Force | Out-Null
                }
                
                Copy-Item -Path $file.FullName -Destination $destination -Force
                Write-Host "Organized: $($file.Name) -> $destination"
                $organized++
            } catch {
                Write-Host "Error organizing $($file.Name): $_" -ForegroundColor Red
                $skipped++
            }
        } else {
            $skipped++
        }
    }
    
    Write-Host ""
    Write-Host "Organization complete!"
    Write-Host "Files organized: $organized"
    Write-Host "Files skipped: $skipped"
}

# Function to rename files with consistent naming
function Rename-Files {
    param(
        [string]$Path,
        [string]$Prefix = "memory_master",
        [string]$Type = "auto"
    )
    
    if (-not (Test-Path $Path)) {
        Write-Host "Error: Path does not exist: $Path"
        return
    }
    
    Write-Host "Renaming files in: $Path"
    Write-Host "Prefix: $Prefix"
    Write-Host ""
    
    $files = Get-ChildItem -Path $Path -File
    
    $counter = 1
    foreach ($file in $files) {
        $extension = $file.Extension
        $date = Get-Date -Format "yyyyMMdd"
        
        # Determine type from extension or parameter
        $fileType = $Type
        if ($Type -eq "auto") {
            switch ($extension.ToLower()) {
                { $_ -in @(".mp4", ".mov", ".avi") } { $fileType = "video" }
                { $_ -in @(".png", ".jpg", ".jpeg") } { $fileType = "screenshot" }
                { $_ -in @(".mp3", ".wav", ".ogg") } { $fileType = "audio" }
                default { $fileType = "file" }
            }
        }
        
        $newName = "${Prefix}_${fileType}_${date}_$($counter.ToString('000'))$extension"
        $newPath = Join-Path $file.DirectoryName $newName
        
        try {
            Rename-Item -Path $file.FullName -NewName $newName
            Write-Host "Renamed: $($file.Name) -> $newName"
            $counter++
        } catch {
            Write-Host "Error renaming $($file.Name): $_" -ForegroundColor Red
        }
    }
    
    Write-Host ""
    Write-Host "Renaming complete!"
}

# Function to generate asset list
function Generate-AssetList {
    param([string]$Path)
    
    if (-not (Test-Path $Path)) {
        Write-Host "Error: Path does not exist: $Path"
        return
    }
    
    Write-Host "Generating asset list for: $Path"
    Write-Host ""
    
    $outputFile = "$Path\asset_list_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
    $files = Get-ChildItem -Path $Path -Recurse -File | Sort-Object FullName
    
    $content = @"
Memory Master Promotional Assets List
Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
========================================

"@
    
    $currentDir = ""
    foreach ($file in $files) {
        $dir = $file.DirectoryName.Replace($Path, "").TrimStart('\')
        if ($dir -ne $currentDir) {
            $content += "`n[$dir]`n"
            $currentDir = $dir
        }
        
        $size = [math]::Round($file.Length / 1MB, 2)
        $content += "  $($file.Name) ($size MB)`n"
    }
    
    $content += @"

Total Files: $($files.Count)
Total Size: $([math]::Round(($files | Measure-Object -Property Length -Sum).Sum / 1MB, 2)) MB
"@
    
    Set-Content -Path $outputFile -Value $content
    Write-Host "Asset list generated: $outputFile"
    Write-Host "Total files: $($files.Count)"
}

# Function to clean up old files
function Cleanup-OldFiles {
    param(
        [string]$Path,
        [int]$DaysOld = 30
    )
    
    if (-not (Test-Path $Path)) {
        Write-Host "Error: Path does not exist: $Path"
        return
    }
    
    Write-Host "Cleaning up files older than $DaysOld days in: $Path"
    Write-Host ""
    
    $cutoffDate = (Get-Date).AddDays(-$DaysOld)
    $files = Get-ChildItem -Path $Path -Recurse -File | Where-Object { $_.LastWriteTime -lt $cutoffDate }
    
    if ($files.Count -eq 0) {
        Write-Host "No old files found."
        return
    }
    
    Write-Host "Found $($files.Count) old files:"
    foreach ($file in $files) {
        Write-Host "  $($file.FullName) (Last modified: $($file.LastWriteTime))"
    }
    
    Write-Host ""
    $confirm = Read-Host "Delete these files? (y/n)"
    
    if ($confirm -eq "y" -or $confirm -eq "Y") {
        $deleted = 0
        foreach ($file in $files) {
            try {
                Remove-Item -Path $file.FullName -Force
                $deleted++
            } catch {
                Write-Host "Error deleting $($file.FullName): $_" -ForegroundColor Red
            }
        }
        Write-Host "Deleted $deleted files."
    } else {
        Write-Host "Cleanup cancelled."
    }
}

# Function to find large files
function Find-LargeFiles {
    param(
        [string]$Path,
        [int]$SizeMB = 100
    )
    
    if (-not (Test-Path $Path)) {
        Write-Host "Error: Path does not exist: $Path"
        return
    }
    
    Write-Host "Finding files larger than $SizeMB MB in: $Path"
    Write-Host ""
    
    $sizeBytes = $SizeMB * 1MB
    $files = Get-ChildItem -Path $Path -Recurse -File | Where-Object { $_.Length -gt $sizeBytes } | Sort-Object Length -Descending
    
    if ($files.Count -eq 0) {
        Write-Host "No large files found."
        return
    }
    
    Write-Host "Large files found:"
    foreach ($file in $files) {
        $size = [math]::Round($file.Length / 1MB, 2)
        Write-Host "  $($file.FullName) ($size MB)"
    }
}

# Main menu
function Show-Menu {
    Write-Host ""
    Write-Host "Select an action:"
    Write-Host "1. Create directory structure"
    Write-Host "2. Organize files from source"
    Write-Host "3. Rename files with consistent naming"
    Write-Host "4. Generate asset list"
    Write-Host "5. Clean up old files"
    Write-Host "6. Find large files"
    Write-Host "7. Exit"
    Write-Host ""
}

# Main execution
switch ($Action.ToLower()) {
    "organize" {
        if ($SourcePath -eq "") {
            $SourcePath = Read-Host "Enter source path (or press Enter for current directory)"
            if ($SourcePath -eq "") {
                $SourcePath = Get-Location
            }
        }
        
        if ($OutputPath -eq "promo_assets") {
            $OutputPath = Read-Host "Enter output path (or press Enter for 'promo_assets')"
            if ($OutputPath -eq "") {
                $OutputPath = "promo_assets"
            }
        }
        
        Organize-Files -SourcePath $SourcePath -OutputPath $OutputPath
    }
    "menu" {
        do {
            Show-Menu
            $choice = Read-Host "Enter choice (1-7)"
            
            switch ($choice) {
                "1" {
                    $path = Read-Host "Enter base path (or press Enter for 'promo_assets')"
                    if ($path -eq "") { $path = "promo_assets" }
                    Create-DirectoryStructure -BasePath $path
                }
                "2" {
                    $source = Read-Host "Enter source path"
                    $output = Read-Host "Enter output path (or press Enter for 'promo_assets')"
                    if ($output -eq "") { $output = "promo_assets" }
                    Organize-Files -SourcePath $source -OutputPath $output
                }
                "3" {
                    $path = Read-Host "Enter path to rename files"
                    $prefix = Read-Host "Enter prefix (or press Enter for 'memory_master')"
                    if ($prefix -eq "") { $prefix = "memory_master" }
                    Rename-Files -Path $path -Prefix $prefix
                }
                "4" {
                    $path = Read-Host "Enter path to generate list"
                    Generate-AssetList -Path $path
                }
                "5" {
                    $path = Read-Host "Enter path to clean up"
                    $days = Read-Host "Enter days old (or press Enter for 30)"
                    if ($days -eq "") { $days = 30 }
                    Cleanup-OldFiles -Path $path -DaysOld ([int]$days)
                }
                "6" {
                    $path = Read-Host "Enter path to search"
                    $size = Read-Host "Enter minimum size in MB (or press Enter for 100)"
                    if ($size -eq "") { $size = 100 }
                    Find-LargeFiles -Path $path -SizeMB ([int]$size)
                }
                "7" {
                    Write-Host "Exiting..."
                    break
                }
                default {
                    Write-Host "Invalid choice. Please try again." -ForegroundColor Red
                }
            }
            
            if ($choice -ne "7") {
                Write-Host ""
                $continue = Read-Host "Press Enter to continue..."
            }
        } while ($choice -ne "7")
    }
    default {
        Write-Host "Usage: .\create_promo_video.ps1 [-Action organize|menu] [-SourcePath <path>] [-OutputPath <path>]"
        Write-Host ""
        Write-Host "Examples:"
        Write-Host "  .\create_promo_video.ps1 -Action organize -SourcePath C:\Recordings -OutputPath promo_assets"
        Write-Host "  .\create_promo_video.ps1 -Action menu"
        Write-Host ""
        Write-Host "Running interactive menu..."
        Write-Host ""
        $Action = "menu"
        # Recursive call to show menu
        & $PSCommandPath -Action menu
    }
}

Write-Host ""
Write-Host "========================================"
Write-Host "Script completed!"
Write-Host "========================================"

