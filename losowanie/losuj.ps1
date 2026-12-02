$ErrorActionPreference = 'Stop'

# Odczytanie wierszy z pliku i przekazanie ich przez potok do Get-Random
$wybranaGra = Get-Content -LiteralPath "$PSScriptRoot\gry.txt" | Get-Random

Write-Output "Wylosowana gra dla ekipy: $wybranaGra"
