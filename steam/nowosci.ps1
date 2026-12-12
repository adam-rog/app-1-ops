$ErrorActionPreference = 'Stop'
$gra = Get-Content -LiteralPath 'steam/gra.json' -Raw | ConvertFrom-Json
$url = "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$($gra.appid)&count=1&maxlength=300&feeds=steam_community_announcements"
$data = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20
$news = $data.appnews.newsitems[0]
Write-Output "$($gra.nazwa) - tytul: $($news.title)"
Write-Output "$($gra.nazwa) - link: $($news.url)"
