<#
.SYNOPSIS
  Generates the purple lightning bolt shown in front of a class's fastest lap (like iRacing's results)
  into tools\iracing-style\images and Images\Icons (installed to ImageLibrary\Blackbox\Icons).
#>
param([string]$Color = '#A66BFF')
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$repo = Split-Path (Split-Path $PSScriptRoot)

$w = 160; $h = 220
$bmp = New-Object System.Drawing.Bitmap $w, $h, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = 'AntiAlias'; $g.Clear([System.Drawing.Color]::Transparent)
# classic bolt: top edge, down-left to the notch, across, down to the tip, back up-right
$pts = @(@(92, 4), @(14, 128), @(70, 128), @(52, 216), @(146, 82), @(88, 82), @(124, 4)) |
       ForEach-Object { New-Object System.Drawing.PointF $_[0], $_[1] }
$g.FillPolygon((New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml($Color))), [System.Drawing.PointF[]]$pts)
$g.Dispose()
foreach ($dir in (Join-Path $PSScriptRoot 'images'), (Join-Path $repo 'Images\Icons')) {
  $path = Join-Path $dir 'Bolt Purple.png'
  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png); $path
}
$bmp.Dispose()
