# Získání instance disku C:
$diskC = Get-CimInstance -ClassName Win32_Volume -Filter "DriveLetter = 'C:'"

Write-Host "Aktuální jmenovka disku C: je '$($diskC.Label)'"

# Ověření a případné přejmenování
if ($diskC.Label -ne 'System') {
    $diskC | Set-CimInstance -Property @{Label = 'System'}
    Write-Host "Disk C: byl úspěšně přejmenován na 'System'." -ForegroundColor Green
} else {
    Write-Host "Disk C: se již jmenuje 'System', není třeba nic měnit." -ForegroundColor Cyan
}