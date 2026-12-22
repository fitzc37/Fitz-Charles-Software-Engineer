# Regenerate the 1200 x 630 social preview on Windows.
Add-Type -AssemblyName System.Drawing
$root = Split-Path -Parent $PSScriptRoot
$bitmap = [System.Drawing.Bitmap]::new(1200, 630)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
function Get-CardColor($hex) { [System.Drawing.ColorTranslator]::FromHtml($hex) }
$dark = Get-CardColor '#141927'
$light = Get-CardColor '#f7f2e8'
$orange = Get-CardColor '#ffb46d'
$soft = Get-CardColor '#b9c0d2'
$teal = Get-CardColor '#83d9c9'
$graphics.Clear($dark)
function Draw-CardText($text, $family, $size, $style, $color, $x, $y) {
    $font = [System.Drawing.Font]::new($family, $size, $style, [System.Drawing.GraphicsUnit]::Pixel)
    $brush = [System.Drawing.SolidBrush]::new($color)
    try { $graphics.DrawString($text, $font, $brush, [single]$x, [single]$y) }
    finally { $brush.Dispose(); $font.Dispose() }
}
$regular = [System.Drawing.FontStyle]::Regular
$italic = [System.Drawing.FontStyle]::Italic
Draw-CardText 'PORTFOLIO / NAIROBI, KENYA' 'Consolas' 21 $regular $teal 62 54
Draw-CardText 'Fitz' 'Georgia' 100 $regular $light 55 125
Draw-CardText 'Charles.' 'Georgia' 100 $italic $orange 55 224
Draw-CardText 'Software engineering student & developer' 'Segoe UI' 27 $regular $light 62 365
Draw-CardText 'Applications / Security / Networking' 'Segoe UI' 22 $regular $soft 62 412
$panel = [System.Drawing.SolidBrush]::new((Get-CardColor '#1b2235'))
$graphics.FillRectangle($panel, 635, 60, 510, 510)
$panel.Dispose()
Draw-CardText 'ENGINEERING STUDIES' 'Consolas' 18 $regular $soft 657 78
[xml]$topology = Get-Content (Join-Path $root 'assets/topology.svg') -Raw
$paths = $topology.SelectNodes("//*[local-name()='g']/*[local-name()='path']")
$pen = [System.Drawing.Pen]::new($orange, 1.05)
foreach ($path in $paths) {
    $previous = $null
    foreach ($match in [regex]::Matches($path.GetAttribute('d'), '([ML])([\d.]+) ([\d.]+)')) {
        $x = [double]::Parse($match.Groups[2].Value, [cultureinfo]::InvariantCulture)
        $y = [double]::Parse($match.Groups[3].Value, [cultureinfo]::InvariantCulture)
        $point = [System.Drawing.PointF]::new([single](646 + $x * .81), [single](145 + $y * .81))
        if ($match.Groups[1].Value -eq 'L' -and $null -ne $previous) {
            $ratio = [Math]::Max(0, [Math]::Min(1, $x / 600))
            $pen.Color = [System.Drawing.Color]::FromArgb(
                [int](255 - 124 * $ratio), [int](180 + 49 * $ratio), [int](109 + 103 * $ratio))
            $graphics.DrawLine($pen, $previous, $point)
        }
        $previous = $point
    }
}
$pen.Dispose()
Draw-CardText 'TOPOLOGY STUDY / FIG. 01' 'Consolas' 16 $regular $soft 657 536
$output = Join-Path $root 'assets/social-card.png'
try { $bitmap.Save($output, [System.Drawing.Imaging.ImageFormat]::Png) }
finally { $graphics.Dispose(); $bitmap.Dispose() }
Write-Output $output
