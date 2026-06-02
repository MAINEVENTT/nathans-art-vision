$js = Get-Content -Path 'bundle.js' -Raw

# Find the complete story
$idx = $js.IndexOf('My name is Nathan')
if ($idx -gt 0) {
    $start = [Math]::Max(0, $idx - 50)
    $end = [Math]::Min($js.Length, $idx + 2000)
    Write-Output "=== NATHAN'S STORY ==="
    Write-Output $js.Substring($start, $end - $start)
}

Write-Output ""
Write-Output "=== PORTRAIT PHOTO CONTEXT ==="
$idx2 = $js.IndexOf('Nathansphoto')
if ($idx2 -gt 0) {
    $start = [Math]::Max(0, $idx2 - 300)
    $end = [Math]::Min($js.Length, $idx2 + 300)
    Write-Output $js.Substring($start, $end - $start)
}

Write-Output ""
Write-Output "=== EQUIPMENT TOTAL ==="
$idx3 = $js.IndexOf('E2=Ac.reduce')
if ($idx3 -gt 0) {
    $start = [Math]::Max(0, $idx3 - 50)
    $end = [Math]::Min($js.Length, $idx3 + 200)
    Write-Output $js.Substring($start, $end - $start)
}

Write-Output ""
Write-Output "=== FUNDRAISING GOAL ==="
$goalPattern = '5000|5,000|goal'
$goalMatches = [regex]::Matches($js, $goalPattern, 'IgnoreCase')
Write-Output "Found $($goalMatches.Count) goal references"
foreach ($gm in $goalMatches) {
    $start = [Math]::Max(0, $gm.Index - 50)
    $end = [Math]::Min($js.Length, $gm.Index + 100)
    Write-Output "---"
    Write-Output $js.Substring($start, $end - $start)
}

Write-Output ""
Write-Output "=== LOGO IMAGE ==="
$logoIdx = $js.IndexOf('e42902fdb_logo')
if ($logoIdx -gt 0) {
    $start = [Math]::Max(0, $logoIdx - 200)
    $end = [Math]::Min($js.Length, $logoIdx + 200)
    Write-Output $js.Substring($start, $end - $start)
}
