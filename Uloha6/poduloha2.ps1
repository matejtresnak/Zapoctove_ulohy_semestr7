# Namapování HKEY_USERS jako PSDrive "HKU" (pokud ještě neexistuje)
if (-not (Get-PSDrive -Name HKU -ErrorAction SilentlyContinue)) {
    New-PSDrive -Name HKU -PSProvider Registry -Root HKEY_USERS | Out-Null
}

$regPath = "HKU:\.DEFAULT\Control Panel\Keyboard"
$propName = "InitialKeyboardIndicators"

# Zjištění aktuálního stavu
$currentValue = (Get-ItemProperty -Path $regPath -Name $propName).$propName
Write-Host "Aktuální hodnota $propName před přihlášením: $currentValue"

# Kontrola: Hodnota končící na '2' (např. 2 nebo 2147483650) znamená zapnutý NumLock
if ($currentValue -eq "2" -or $currentValue -eq "2147483650") {
    Write-Host "NumLock je již před přihlášením ZAPNUTÝ. Není třeba nic měnit." -ForegroundColor Green
}
else {
    Write-Host "NumLock je VYPNUTÝ. Měním hodnotu na 2 (Zapnuto)..." -ForegroundColor Yellow
    Set-ItemProperty -Path $regPath -Name $propName -Value "2"
    Write-Host "Změna byla úspěšně provedena." -ForegroundColor Green
}