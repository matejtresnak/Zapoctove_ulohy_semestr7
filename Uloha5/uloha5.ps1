# Načtení textu od uživatele
$text = Read-Host -Prompt "Zadejte text"

# Počet znaků včetně mezer
$znakySMezerami = $text.Length

# Počet znaků bez mezer (odstranění všech bílých znaků)
$znakyBezMezer = ($text -replace '\s', '').Length

# Počet samohlásek (české samohlásky včetně dlouhých a 'y/ý')
$samohlaskyMatches = [regex]::Matches($text, '[aáeéěiíoóuúůyýAÁEÉĚIÍOÓUÚŮYÝ]')
$pocetSamohlasek = $samohlaskyMatches.Count

# Počet slov (rozdělení podle mezer a vynechání prázdných položek)
$slova = $text.Split([char[]]@(' ', "`t", "`n", "`r"), [System.StringSplitOptions]::RemoveEmptyEntries)
$pocetSlov = $slova.Count

# Výpis výsledků
Write-Host "--- Výsledky analýzy ---"
Write-Host "Počet znaků s mezerami:  $znakySMezerami"
Write-Host "Počet znaků bez mezer: $znakyBezMezer"
Write-Host "Počet samohlásek:      $pocetSamohlasek"
Write-Host "Počet slov:            $pocetSlov"