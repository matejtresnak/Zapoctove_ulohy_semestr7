# ==========================================
# ŘEŠENÍ 1: Pomocí CIM rozhraní
# ==========================================

# A) Uzamčené účty
Write-Host "--- Uzamčené účty (CIM) ---" -ForegroundColor Cyan
Get-CimInstance -ClassName Win32_UserAccount -Filter "Lockout = True" | Select-Object Name, Domain, Status | Format-Table

# B) Nepoužité účty - nikdy se nepřihlásili 
Write-Host "--- Účty bez jediného přihlášení (CIM) ---" -ForegroundColor Cyan
$profily = Get-CimInstance -ClassName Win32_UserProfile
Get-CimInstance -ClassName Win32_UserAccount | Where-Object { $_.SID -notin $profily.SID } | Select-Object Name, Domain | Format-Table

# ==========================================
# ŘEŠENÍ 2: Nativní PS cmdlet
# ==========================================

Write-Host "--- Účty bez jediného přihlášení (Nativní PS cmdlet) ---" -ForegroundColor Cyan
Get-LocalUser | Where-Object { $null -eq $_.LastLogon } | Select-Object Name, LastLogon, Enabled | Format-Table