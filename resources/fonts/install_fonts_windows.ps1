param([switch]$Check)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing, PresentationCore
$fontDir = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Fonts'
$key = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
$fonts = [ordered]@{
    'SimSun'         = 'simsun.ttc'
    'SimHei'         = 'simhei.ttf'
    'Times New Roman'             = 'times.ttf'
    'Times New Roman Bold'        = 'timesbd.ttf'
    'Times New Roman Italic'      = 'timesi.ttf'
    'Times New Roman Bold Italic' = 'timesbi.ttf'
}

# Use physical faces only, excluding bold or italic synthesized by Windows.
$english = [Globalization.CultureInfo]::GetCultureInfo('en-US')
$installed = foreach ($family in [Windows.Media.Fonts]::SystemFontFamilies) {
    $familyName = $family.FamilyNames[$english]
    if ($familyName -notin @('SimSun', 'SimHei', 'Times New Roman')) { continue }
    foreach ($face in $family.GetTypefaces()) {
        $glyph = $null
        if (-not $face.TryGetGlyphTypeface([ref]$glyph) -or $glyph.StyleSimulations -ne 'None') { continue }
        $label = $familyName
        if ($glyph.Weight.ToOpenTypeWeight() -ge 700) { $label += ' Bold' }
        if ($glyph.Style -eq [Windows.FontStyles]::Italic) { $label += ' Italic' }
        $label
    }
}

function Install-UserFont($name, $file) {
    $source = Join-Path $PSScriptRoot $file
    $target = Join-Path $fontDir $file
    $collection = New-Object System.Drawing.Text.PrivateFontCollection
    try {
        $collection.AddFontFile($source)
        $names = foreach ($family in $collection.Families) { $family.GetName(1033) }
        $expected = $name -replace ' (Bold Italic|Bold|Italic)$', ''
        if ($names -notcontains $expected) { throw "字体名称与 $name 不符，已跳过 $file" }
    } finally {
        $collection.Dispose()
    }

    $label = $name + ' (TrueType)'
    if ((Test-Path -LiteralPath $target) -or
        ((Test-Path -LiteralPath $key) -and (Get-Item -LiteralPath $key).GetValueNames() -contains $label)) {
        throw "已有同名文件或注册项，未覆盖。请重新登录后检查 $name"
    }

    [void][IO.Directory]::CreateDirectory($fontDir)
    if (-not (Test-Path -LiteralPath $key)) { New-Item -Path $key | Out-Null }
    [IO.File]::Copy($source, $target, $false)
    try {
        New-ItemProperty -LiteralPath $key -Name $label -Value $target -PropertyType String | Out-Null
    } catch {
        [IO.File]::Delete($target)
        throw
    }
}

$failed = $false
$changed = $false
foreach ($name in $fonts.Keys) {
    if ($installed -contains $name) {
        Write-Host "已安装：$name"
    } elseif ($Check) {
        Write-Warning "未检测到：$name"
        $failed = $true
    } else {
        try {
            Install-UserFont $name $fonts[$name]
            Write-Host "已为当前用户注册：$name"
            $changed = $true
        } catch {
            Write-Warning "$name 安装失败：$_"
            $failed = $true
        }
    }
}
if ($changed) { Write-Host '请注销并重新登录 Windows，然后运行 install_fonts_windows.bat --check 复核。' }
if ($failed) { exit 1 }
