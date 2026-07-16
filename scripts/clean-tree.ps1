Add-Type -AssemblyName System.Drawing
$path = Join-Path $PSScriptRoot "..\assets\Daves.png"
$bmp = [System.Drawing.Bitmap]::FromFile($path)
$w = $bmp.Width
$h = $bmp.Height
$corner = $bmp.GetPixel(0, 0)
$br = $corner.R; $bg = $corner.G; $bb = $corner.B
$tol = 45
$visited = New-Object bool[] ($w * $h)
$q = New-Object System.Collections.Generic.Queue[int]

function Matches($c) {
    return [Math]::Abs($c.R - $br) -le $tol -and [Math]::Abs($c.G - $bg) -le $tol -and [Math]::Abs($c.B - $bb) -le $tol
}

function TryAdd([int]$x, [int]$y) {
    if ($x -lt 0 -or $y -lt 0 -or $x -ge $w -or $y -ge $h) { return }
    $idx = $y * $w + $x
    if ($visited[$idx]) { return }
    $c = $bmp.GetPixel($x, $y)
    if ($c.A -lt 8 -or -not (Matches $c)) { return }
    $visited[$idx] = $true
    $null = $q.Enqueue($idx)
}

for ($x = 0; $x -lt $w; $x++) { TryAdd $x 0; TryAdd $x ($h - 1) }
for ($y = 0; $y -lt $h; $y++) { TryAdd 0 $y; TryAdd ($w - 1) $y }

while ($q.Count -gt 0) {
    $idx = $q.Dequeue()
    $x = $idx % $w
    $y = [int][Math]::Floor($idx / $w)
    $bmp.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, 0, 0, 0)) | Out-Null
    TryAdd ($x + 1) $y
    TryAdd ($x - 1) $y
    TryAdd $x ($y + 1)
    TryAdd $x ($y - 1)
}

for ($y = 0; $y -lt $h; $y++) {
    for ($x = 0; $x -lt $w; $x++) {
        $c = $bmp.GetPixel($x, $y)
        if ($c.A -lt 8) { continue }
        $lum = ($c.R + $c.G + $c.B) / 3
        $sat = [Math]::Max($c.R, [Math]::Max($c.G, $c.B)) - [Math]::Min($c.R, [Math]::Min($c.G, $c.B))
        $foliage = ($c.G -gt ($c.R + 14)) -and ($c.G -gt ($c.B + 10)) -and ($sat -ge 22)
        $trunk = ($c.R -gt 48) -and ($c.R -gt ($c.G + 4)) -and ($c.R -gt ($c.B + 4)) -and ($sat -ge 10)
        if ($foliage -or $trunk) { continue }
        if ($sat -lt 50 -or ($y -gt $h * 0.62 -and $lum -lt 180)) {
            $bmp.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, 0, 0, 0)) | Out-Null
        }
    }
}

$minX = $w; $minY = $h; $maxX = 0; $maxY = 0
for ($y = 0; $y -lt $h; $y++) {
    for ($x = 0; $x -lt $w; $x++) {
        if ($bmp.GetPixel($x, $y).A -gt 10) {
            if ($x -lt $minX) { $minX = $x }
            if ($y -lt $minY) { $minY = $y }
            if ($x -gt $maxX) { $maxX = $x }
            if ($y -gt $maxY) { $maxY = $y }
        }
    }
}

$tw = $maxX - $minX + 1
$th = $maxY - $minY + 1
$out = New-Object System.Drawing.Bitmap $tw, $th, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [System.Drawing.Graphics]::FromImage($out)
$src = New-Object System.Drawing.Rectangle $minX, $minY, $tw, $th
$dst = New-Object System.Drawing.Rectangle 0, 0, $tw, $th
$g.DrawImage($bmp, $dst, $src, [System.Drawing.GraphicsUnit]::Pixel)
$g.Dispose()
$bmp.Dispose()
$out.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
$out.Dispose()
Write-Output "Cleaned tree saved: ${tw}x${th}"
