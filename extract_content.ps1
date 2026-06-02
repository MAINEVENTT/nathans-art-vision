$js = Get-Content -Path 'bundle.js' -Raw

# Find the full story text - extract all long text between quotes
Write-Output "=== FULL STORY TEXT ==="
$storyPattern = 'My name is Nathan[^`]*?(?=`|""\))'
$m = [regex]::Match($js, $storyPattern)
if ($m.Success) {
    Write-Output $m.Value.Substring(0, [Math]::Min(3000, $m.Value.Length))
}

Write-Output ""
Write-Output "=== EQUIPMENT ITEMS ==="
# Look for iPad Pro, Apple Pencil, etc with prices
$pricePattern = '(?:\x{00A3}|\\u00a3|GBP|price|Price)[^`]{1,100}'
$priceMatches = [regex]::Matches($js, $pricePattern, 'IgnoreCase')
$priceMatches | ForEach-Object { Write-Output "---"; Write-Output $_.Value }

Write-Output ""
Write-Output "=== LOOK FOR CONTENT NEAR IMAGES ==="
# Find context around Drawing images
foreach ($name in @('Drawing1', 'Drawing2', 'Drawing3', 'Drawing4', 'Drawing5', 'Drawing7', 'Drawing8')) {
    $idx = $js.IndexOf($name)
    if ($idx -gt 0) {
        $start = [Math]::Max(0, $idx - 200)
        $end = [Math]::Min($js.Length, $idx + 300)
        Write-Output "--- Context for $name ---"
        Write-Output $js.Substring($start, $end - $start)
    }
}

Write-Output ""
Write-Output "=== EQUIPMENT SECTION ==="
$equipPattern = 'iPad Pro[^`]{1,500}'
$m = [regex]::Match($js, $equipPattern)
if ($m.Success) { Write-Output $m.Value.Substring(0, [Math]::Min(500, $m.Value.Length)) }

$equipPattern2 = 'Apple Pencil[^`]{1,500}'
$m2 = [regex]::Match($js, $equipPattern2)
if ($m2.Success) { Write-Output "---"; Write-Output $m2.Value.Substring(0, [Math]::Min(500, $m2.Value.Length)) }

$equipPattern3 = 'Apple Keyboard|Magic Keyboard[^`]{1,500}'
$m3 = [regex]::Match($js, $equipPattern3, 'IgnoreCase')
if ($m3.Success) { Write-Output "---"; Write-Output $m3.Value.Substring(0, [Math]::Min(500, $m3.Value.Length)) }
