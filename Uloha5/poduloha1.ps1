# Zjištění všech vlastností třídy Win32_Printer a jejich okamžitý výpis
(Get-CimClass -ClassName Win32_Printer).CimClassProperties | Select-Object Name, CimType | Format-Table

# Změna umístění tiskárny s názvem "Fax"
$fax = Get-CimInstance -ClassName Win32_Printer -Filter "Name = 'Fax'"

if ($fax) {
    $fax | Set-CimInstance -Property @{Location = "Kancelář 123"}
    Write-Host "Umístění faxu bylo změněno." -ForegroundColor Green
} else {
    Write-Host "Tiskárna s názvem 'Fax' nebyla v systému nalezena." -ForegroundColor Yellow
}