$ErrorActionPreference = 'Stop'
$appid = 570
$data = Invoke-RestMethod -Uri "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid" -UseBasicParsing -TimeoutSec 20
Write-Output "Gra: $appid, gracze online: $($data.response.player_count)"
