# Nastavenie počiatočnej cesty na aktuálny adresár, v ktorom sa nachádzame
$aktualnaCesta = (Get-Location).Path

while ($true) {
    Clear-Host
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "Aktuálny adresár: $aktualnaCesta" -ForegroundColor Yellow
    Write-Host "=========================================" -ForegroundColor Cyan

    # Načítanie súborov a podadresárov (s ošetrením chýb pri neprístupných zložkách)
    $subory = Get-ChildItem -Path $aktualnaCesta -File -ErrorAction SilentlyContinue
    $adresar = Get-ChildItem -Path $aktualnaCesta -Directory -ErrorAction SilentlyContinue

    # Výpočet štatistík o súboroch
    $pocetSuborov = ($subory | Measure-Object).Count

    if ($pocetSuborov -gt 0) {
        $statistiky = $subory | Measure-Object -Property Length -Minimum -Maximum
        $minVelkost = "$($statistiky.Minimum) B"
        $maxVelkost = "$($statistiky.Maximum) B"
    } else {
        $minVelkost = "0 B (žiadne súbory)"
        $maxVelkost = "0 B (žiadne súbory)"
    }

    # Výpis základných informácií
    Write-Host "Počet súborov: $pocetSuborov"
    Write-Host "Veľkosť najmenšieho súboru: $minVelkost"
    Write-Host "Veľkosť najväčšieho súboru: $maxVelkost"
    Write-Host ""

    # Výpis očíslovaného zoznamu podadresárov
    Write-Host "Podadresáre:" -ForegroundColor Green
    if ($adresar.Count -eq 0) {
        Write-Host "  (Žiadne podadresáre)" -ForegroundColor DarkGray
    } else {
        for ($i = 0; $i -lt $adresar.Count; $i++) {
            # Číslujeme od 1 pre lepšiu prehľadnosť používateľa
            Write-Host "  [$($i + 1)] $($adresar[$i].Name)"
        }
    }

    Write-Host ""
    Write-Host "-----------------------------------------" -ForegroundColor Cyan
    Write-Host "Ovládanie: [číslo] vstup do adresára | [U] o úroveň vyššie | [Q] koniec" -ForegroundColor Gray
    
    # Načítanie vstupu od používateľa
    $vstup = Read-Host "Zadajte voľbu"

    # Spracovanie voľby
    if ($vstup -match '^[qQ]$') {
        Write-Host "Ukončujem program..." -ForegroundColor Cyan
        break
    }
    elseif ($vstup -match '^[uU]$') {
        $rodic = Split-Path -Path $aktualnaCesta -Parent
        if (-not [string]::IsNullOrEmpty($rodic)) {
            $aktualnaCesta = $rodic
        } else {
            Write-Host "Už ste v koreňovom adresári (vyššie sa ísť nedá)!" -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }
    elseif ($vstup -match '^\d+$') {
        $index = [int]$vstup - 1
        if ($index -ge 0 -and $index -lt $adresar.Count) {
            $novaCesta = $adresar[$index].FullName
            # Overenie, či má používateľ práva na vstup do adresára
            if (Test-Path -Path $novaCesta) {
                try {
                    # Skúšobné načítanie obsahu kvôli oprávneniam
                    Get-ChildItem -Path $novaCesta -ErrorAction Stop | Out-Null
                    $aktualnaCesta = $novaCesta
                } catch {
                    Write-Host "Prístup do adresára bol odmietnutý!" -ForegroundColor Red
                    Start-Sleep -Seconds 1
                }
            }
        } else {
            Write-Host "Neplatné číslo adresára!" -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }
    else {
        Write-Host "Neplatný vstup! Zadajte číslo, U alebo Q." -ForegroundColor Red
        Start-Sleep -Seconds 1
    }
}