# Pole pro uložení všech nalezených položek
$allSoftware = @()

# 1. Zdroj: Registr (64-bit HKLM, 32-bit WOW6432Node a uživatelský HKCU)
$regPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*",
    "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*"
)

foreach ($path in $regPaths) {
    if (Test-Path $path) {
        $items = Get-ItemProperty -Path $path -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName }
        foreach ($item in $items) {
            $allSoftware += [PSCustomObject]@{
                Name      = $item.DisplayName.Trim()
                Version   = $item.DisplayVersion
                Publisher = $item.Publisher
                Source    = "Registry ($($path.Split('\')[0]))"
            }
        }
    }
}

# 2. Zdroj: Microsoft Store / UWP balíčky (Get-AppxPackage)
$appxItems = Get-AppxPackage -ErrorAction SilentlyContinue | Where-Object { -not $_.IsFramework }
foreach ($app in $appxItems) {
    $allSoftware += [PSCustomObject]@{
        Name      = $app.Name
        Version   = $app.Version
        Publisher = $app.Publisher
        Source    = "AppxPackage"
    }
}

# 3. Zdroj: FileSystem Provider (složky v Program Files pro zachycení portable aplikací)
$pfPaths = @("C:\Program Files", "C:\Program Files (x86)")
foreach ($pf in $pfPaths) {
    if (Test-Path $pf) {
        $dirs = Get-ChildItem -Path $pf -Directory -ErrorAction SilentlyContinue
        foreach ($dir in $dirs) {
            $allSoftware += [PSCustomObject]@{
                Name      = $dir.Name
                Version   = "N/A"
                Publisher = "N/A"
                Source    = "FileSystem ($pf)"
            }
        }
    }
}

# Odstranění duplicit podle názvu programu (Name) a seřazení podle abecedy
$uniqueSoftware = $allSoftware | Sort-Object Name -Unique

# Výpis výsledků do tabulky
$uniqueSoftware | Format-Table -AutoSize