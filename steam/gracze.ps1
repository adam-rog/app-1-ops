$ErrorActionPreference = 'Stop'
$gra = Get-Content -LiteralPath 'steam/gra.json' -Raw | ConvertFrom-Json
$data = Invoke-RestMethod -Uri "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$($gra.appid)" -UseBasicParsing -TimeoutSec 20
Write-Output "$($gra.nazwa) (appid $($gra.appid)), gracze online: $($data.response.player_count)"
