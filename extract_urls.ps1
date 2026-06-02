$wc = New-Object System.Net.WebClient
$js = $wc.DownloadString('https://nathan-arts-vision.base44.app/assets/index-BhuWqKym.js')
$js | Out-File -FilePath 'bundle.js' -Encoding UTF8

# Extract all media.base44.com URLs
$pattern = 'https://media\.base44\.com[^\s"''`,)}\]>]+'
$matches = [regex]::Matches($js, $pattern)
$urls = $matches | ForEach-Object { $_.Value } | Sort-Object -Unique

Write-Output "=== Found $($urls.Count) unique CDN URLs ==="
$urls | ForEach-Object { Write-Output $_ }

# Also extract story text - look for long strings
Write-Output ""
Write-Output "=== Looking for story content ==="
$storyPattern = '(?:My name is|I am Nathan|started drawing|digital art|Lagos|Nigeria)[^"]{50,500}'
$storyMatches = [regex]::Matches($js, $storyPattern)
$storyMatches | ForEach-Object { Write-Output "---"; Write-Output $_.Value }

# Also look for equipment/product names and prices
Write-Output ""
Write-Output "=== Looking for equipment data ==="
$equipPattern = '(?:MacBook|iPad|Wacom|Pencil|tablet|monitor|laptop|stylus|drawing)[^"]{10,200}'
$equipMatches = [regex]::Matches($js, $equipPattern, 'IgnoreCase')
$equipMatches | ForEach-Object { Write-Output "---"; Write-Output $_.Value }
