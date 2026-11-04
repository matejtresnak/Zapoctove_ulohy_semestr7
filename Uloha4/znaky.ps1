function Get-TextStatistika {
    param([string]$Text)
    
    # Znaky s mezerami a bez nich
    $znakySMezerami = $Text.Length
    $znakyBezMezer = $Text.Replace(" ", "").Length
    
    # OPRAVA: Přidáno písmeno 'ě' do seznamu samohlásek
    $samohlasky = [regex]::Matches($Text, '(?i)[aeiouyáéíóúůýě]')
    $pocetSamohlasek = $samohlasky.Count
    
    # Počet slov (rozdělení textu podle jakýchkoliv mezer)
    $slova = $Text -split '\s+' | Where-Object { $_ -ne '' }
    $pocetSlov = $slova.Count
    
    # Výpis výsledků
    Write-Host "`n--- Výsledky analýzy ---" -ForegroundColor Cyan
    Write-Host "Počet znaků s mezerami: $znakySMezerami"
    Write-Host "Počet znaků bez mezer: $znakyBezMezer"
    Write-Host "Počet samohlásek: $pocetSamohlasek"
    Write-Host "Počet slov: $pocetSlov"
}

# Načtení vstupu od uživatele
$uzivatelskyVstup = Read-Host "Zadejte text k analýze:"

if (![string]::IsNullOrWhiteSpace($uzivatelskyVstup)) {
    Get-TextStatistika -Text $uzivatelskyVstup
}