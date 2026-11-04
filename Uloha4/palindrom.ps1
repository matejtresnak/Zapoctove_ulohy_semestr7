function Test-Palindrom {
    param([string]$Text)
    
    # Odstranění mezer a převod na malá písmena
    $cistyText = $Text.Replace(" ", "").ToLower()
    
    # Odstranění diakritiky
    $normalizovanyText = $cistyText.Normalize([System.Text.NormalizationForm]::FormD)
    $textBezDiakritiky = $normalizovanyText -replace '\p{Mn}', ''
    
    # Vytvoření obráceného textu
    $znaky = $textBezDiakritiky.ToCharArray()
    [Array]::Reverse($znaky)
    $obracenyText = -join $znaky
    
    # Porovnání
    if ($textBezDiakritiky -eq $obracenyText) {
        Write-Host "'$Text' JE palindrom." -ForegroundColor Green
    } else {
        Write-Host "'$Text' NENÍ palindrom." -ForegroundColor Red
    }
}

# Načtení vstupu od uživatele
$uzivatelskyVstup = Read-Host "Zadejte text k ověření"

if (![string]::IsNullOrWhiteSpace($uzivatelskyVstup)) {
    Test-Palindrom -Text $uzivatelskyVstup
}