param(
    [Parameter(Mandatory=$true)]
    [int]$AppId
)

$ErrorActionPreference = 'Stop'

$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$AppId"
$response = (Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20).response

Write-Host "Identyfikator gry (AppId): $AppId"
Write-Host "Liczba graczy online: $($response.player_count)"
