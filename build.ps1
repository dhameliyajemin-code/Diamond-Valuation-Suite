# PowerShell build script to compile sub-calculator pages into Base64 strings in index.html

$roughHtmlPath = "../P2R/p2r.html"
$polishHtmlPath = "../Polish Calc/Polish_Calculator_Excel_UI_2.html"
$indexPath = "index.html"

# Resolve absolute paths
$roughAbsPath = Resolve-Path $roughHtmlPath
$polishAbsPath = Resolve-Path $polishHtmlPath
$indexAbsPath = Resolve-Path $indexPath

Write-Host "Encoding $roughHtmlPath..."
$roughBytes = [System.IO.File]::ReadAllBytes($roughAbsPath)
$roughB64 = [Convert]::ToBase64String($roughBytes)

Write-Host "Encoding $polishHtmlPath..."
$polishBytes = [System.IO.File]::ReadAllBytes($polishAbsPath)
$polishB64 = [Convert]::ToBase64String($polishBytes)

# Read index.html content
Write-Host "Reading $indexPath..."
$indexContent = [System.IO.File]::ReadAllText($indexAbsPath)

# Replace the base64 variables in index.html
Write-Host "Updating Base64 strings in index.html..."
$indexContent = $indexContent -replace 'const roughBase64\s*=\s*"[^"]*"', "const roughBase64 = `"$roughB64`""
$indexContent = $indexContent -replace 'const polishBase64\s*=\s*"[^"]*"', "const polishBase64 = `"$polishB64`""

# Write back to index.html
[System.IO.File]::WriteAllText($indexAbsPath, $indexContent)
Write-Host "Success: index.html has been updated!"
