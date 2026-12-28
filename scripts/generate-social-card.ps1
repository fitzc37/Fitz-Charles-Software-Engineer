# Regenerate the 1200 x 630 portfolio preview on Windows.
Add-Type -AssemblyName System.Drawing
$root = Split-Path -Parent $PSScriptRoot
$bitmap = [System.Drawing.Bitmap]::new(1200, 630)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
function Get-CardColor($hex) { [System.Drawing.ColorTranslator]::FromHtml($hex) }
$forest = Get-CardColor '#283b30'
$light = Get-CardColor '#f5f2eb'
$accent = Get-CardColor '#e8b08d'
$soft = Get-CardColor '#d7dfd4'
$graphics.Clear($forest)
function Draw-CardText($text, $family, $size, $style, $color, $x, $y) {
    $font = [System.Drawing.Font]::new($family, $size, $style, [System.Drawing.GraphicsUnit]::Pixel)
    $brush = [System.Drawing.SolidBrush]::new($color)
    try { $graphics.DrawString($text, $font, $brush, [single]$x, [single]$y) }
    finally { $brush.Dispose(); $font.Dispose() }
}
$regular = [System.Drawing.FontStyle]::Regular
Draw-CardText 'NAIROBI, KENYA' 'Segoe UI' 20 $regular $accent 62 64
Draw-CardText 'Fitz' 'Georgia' 100 $regular $light 55 139
Draw-CardText 'Charles' 'Georgia' 100 $regular $light 55 243
Draw-CardText 'Software engineering student' 'Trebuchet MS' 27 $regular $light 62 390
Draw-CardText 'Apps and websites for everyday needs' 'Trebuchet MS' 21 $regular $soft 62 435
$portrait = [System.Drawing.Image]::FromFile((Join-Path $root 'assets/img/fitz-charles-headshot.jpeg'))
$destination = [System.Drawing.Rectangle]::new(665, 58, 475, 514)
$sourceWidth = [double]$portrait.Width
$sourceHeight = [double]$portrait.Height
$sourceRatio = $sourceWidth / $sourceHeight
$targetRatio = [double]$destination.Width / $destination.Height
if ($sourceRatio -gt $targetRatio) {
    $cropWidth = $sourceHeight * $targetRatio
    $source = [System.Drawing.Rectangle]::new([int](($sourceWidth - $cropWidth) / 2), 0, [int]$cropWidth, [int]$sourceHeight)
} else {
    $cropHeight = $sourceWidth / $targetRatio
    $source = [System.Drawing.Rectangle]::new(0, [int](($sourceHeight - $cropHeight) / 2), [int]$sourceWidth, [int]$cropHeight)
}
try { $graphics.DrawImage($portrait, $destination, $source, [System.Drawing.GraphicsUnit]::Pixel) }
finally { $portrait.Dispose() }
$output = Join-Path $root 'assets/social-card.png'
try { $bitmap.Save($output, [System.Drawing.Imaging.ImageFormat]::Png) }
finally { $graphics.Dispose(); $bitmap.Dispose() }
Write-Output $output
