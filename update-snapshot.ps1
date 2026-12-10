# Saves current weather for all five CAC campuses into snapshot.js.
# index.html shows this saved weather whenever the live service can't be reached.
# Run it any time (or on a schedule) to keep the fallback fresh.
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$url = 'https://api.open-meteo.com/v1/forecast?latitude=32.9409,33.4085,33.1714,33.0617,32.9877' +
  '&longitude=-111.4856,-111.5585,-111.5719,-112.0390,-110.7697' +
  '&current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,cloud_cover,wind_speed_10m,wind_direction_10m,wind_gusts_10m' +
  '&hourly=temperature_2m,apparent_temperature,weather_code,precipitation_probability,is_day,uv_index,cloud_cover' +
  '&daily=weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset,uv_index_max,precipitation_probability_max' +
  '&temperature_unit=fahrenheit&wind_speed_unit=mph&precipitation_unit=inch&timezone=America%2FPhoenix&forecast_days=7'
$json = (Invoke-WebRequest -Uri $url -UseBasicParsing).Content
$at = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
$out = "window.CAC_SNAPSHOT={at:$at,data:$json};"
[IO.File]::WriteAllText((Join-Path $here 'snapshot.js'), $out, (New-Object Text.UTF8Encoding $false))
Write-Host "snapshot.js updated ($([math]::Round($out.Length/1KB)) KB)"
