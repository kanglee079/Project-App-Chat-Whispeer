# Flutter Build Clean Script for Windows
# Usage: .\clean-build.ps1
# [UTF-8]

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Flutter Build Clean Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Stop Gradle daemon
Write-Host "[1/5] Stopping Gradle daemon..." -ForegroundColor Yellow
if (Test-Path "android\gradlew.bat") {
    Push-Location android
    & ".\gradlew.bat" --stop 2>$null
    Pop-Location
    Write-Host "    OK - Gradle daemon stopped" -ForegroundColor Green
} else {
    Write-Host "    WARN - gradlew.bat not found" -ForegroundColor Yellow
}

# Step 2: Stop Java/Gradle/Dart processes
Write-Host "[2/5] Stopping related processes..." -ForegroundColor Yellow
$processes = Get-Process | Where-Object {
    $_.ProcessName -match "java|gradle|dart" -and 
    $_.Id -ne $PID
}
if ($processes) {
    $processes | ForEach-Object {
        Write-Host "    Stopping: $($_.ProcessName) (PID: $($_.Id))" -ForegroundColor Yellow
        Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue
    }
    Write-Host "    OK - Processes stopped" -ForegroundColor Green
} else {
    Write-Host "    OK - No processes running" -ForegroundColor Green
}

# Step 3: Wait for processes to close
Write-Host "[3/5] Waiting for processes to close..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Step 4: Delete build directory with retry logic
Write-Host "[4/5] Deleting build directory..." -ForegroundColor Yellow
if (Test-Path "build") {
    $maxRetries = 5
    $retryCount = 0
    $success = $false
    
    while ($retryCount -lt $maxRetries -and -not $success) {
        try {
            # Try to unlock and delete
            Get-ChildItem -Path "build" -Recurse | ForEach-Object {
                $_.Attributes = "Normal"
            }
            Remove-Item -Path "build" -Recurse -Force -ErrorAction Stop
            $success = $true
            Write-Host "    OK - Build directory deleted successfully!" -ForegroundColor Green
        } catch {
            $retryCount++
            $errorMsg = $_.Exception.Message
            Write-Host "    Retry $retryCount/$maxRetries failed: $errorMsg" -ForegroundColor Yellow
            
            if ($retryCount -lt $maxRetries) {
                Start-Sleep -Seconds 2
                # Try to kill processes again
                Get-Process | Where-Object {
                    $_.ProcessName -match "java|gradle|dart" -and 
                    $_.Id -ne $PID
                } | Stop-Process -Force -ErrorAction SilentlyContinue
            }
        }
    }
    
    if (-not $success) {
        Write-Host ""
        Write-Host "ERROR: Cannot delete build directory!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Please try:" -ForegroundColor Yellow
        Write-Host "  1. Close Android Studio/VS Code completely" -ForegroundColor White
        Write-Host "  2. Close emulator if running" -ForegroundColor White
        Write-Host "  3. Temporarily disable antivirus" -ForegroundColor White
        Write-Host "  4. Restart computer" -ForegroundColor White
        Write-Host "  5. Manually delete: $PWD\build" -ForegroundColor White
        Write-Host ""
        exit 1
    }
} else {
    Write-Host "    OK - Build directory not found" -ForegroundColor Green
}

# Step 5: Run flutter clean
Write-Host "[5/5] Running flutter clean..." -ForegroundColor Yellow
flutter clean
if ($LASTEXITCODE -eq 0) {
    Write-Host "    OK - Flutter clean successful!" -ForegroundColor Green
} else {
    Write-Host "    WARN - Flutter clean had warnings (can be ignored)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Done! You can now run: flutter run" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
