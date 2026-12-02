$ErrorActionPreference = 'Stop'

$url = 'https://store.steampowered.com/api/appdetails?appids=620&cc=pl'
$response = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

if (-not $response.'620'.success -or -not $response.'620'.data.price_overview) {
    throw 'Brak ceny w odpowiedzi Steam.'
}

$cena = $response.'620'.data.price_overview
$finalPrice = $cena.final / 100
$currency = $cena.currency

"$finalPrice $currency"
