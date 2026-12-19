$ErrorActionPreference = 'Stop'
$degrees = @('学术型硕士','专业学位硕士','同等学力硕士','学术型硕士留学生','专业学位硕士留学生',
             '学术型博士','专业学位博士','同等学力博士','博士留学生')
$names = @('formal','single','double')
$folder = Join-Path $PSScriptRoot 'local'
Write-Host '华南理工大学学位论文封面'
$dir = [IO.Directory]::CreateDirectory($folder)
if ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw '请使用实际的 local 文件夹。' }
$action = '1'
if ($names | Where-Object { Test-Path -LiteralPath (Join-Path $folder "$_.docx") }) {
    $action = Read-Host '1 补齐缺少的模板   2 导出 PDF [2]   0 退出'
}
if ($action -eq '0') { exit 0 }
if ($action -eq '1') {
    for ($i=0; $i -lt $degrees.Count; $i++) { Write-Host ($i+1) $degrees[$i] }
    $choice = Read-Host '请选择学位类型（0 退出）'
    if ($choice -eq '0') { exit 0 }
    if ($choice -notmatch '^[1-9]$') { throw '编号无效' }
    $degree = $degrees[[int]$choice - 1]
    foreach ($name in $names) {
        $file = Join-Path $folder "$name.docx"
        if (Test-Path -LiteralPath $file) {
            Write-Host "保留已有文件，请确认学位类型：$file"
        } else {
            [IO.File]::Copy((Join-Path $PSScriptRoot "templates\$degree\$name.docx"), $file, $false)
            Write-Host "已复制 $degree/$name.docx"
        }
    }
    Write-Host "请填写并保存到 ${folder}，关闭文档后再次运行脚本导出。"
    $edit = Read-Host '用默认应用打开哪份？1 正式  2 单盲  3 双盲  回车跳过'
    if ($edit -match '^[1-3]$') {
        Invoke-Item -LiteralPath (Join-Path $folder ($names[[int]$edit - 1] + '.docx'))
    }
    exit 0
}
if ($action -notin @('2','')) { throw '操作无效' }
$choice = Read-Host '导出 1 正式  2 单盲  3 双盲  4 全部 [4]  0 退出'
if ($choice -eq '0') { exit 0 }
if ($choice -match '^[1-3]$') { $names = @($names[[int]$choice - 1]) }
elseif ($choice -notin @('4','')) { throw '编号无效' }

$word = $null
$failed = $false
try {
    foreach ($name in $names) {
        $source = Join-Path $folder "$name.docx"
        $dest = Join-Path $folder "$name.pdf"
        $tmp = Join-Path $folder ("export-" + [guid]::NewGuid() + ".pdf")
        $doc = $null
        try {
            if (-not [IO.File]::Exists($source)) { throw "找不到 $source" }
            $replace = Test-Path -LiteralPath $dest
            if ($replace -and (Read-Host "替换已有 $name.pdf（可能含签字页）？[y/N]") -ne 'y') { continue }
            if (-not $word) {
                $word = New-Object -ComObject Word.Application
                $word.Visible = $false
                $word.AutomationSecurity = 3  # Disable macros in documents opened by this instance.
            }
            $doc = $word.Documents.Open($source, $false, $true, $false)
            $doc.Repaginate()
            $pages = $doc.ComputeStatistics(2)  # wdStatisticPages
            if (($name -eq 'formal' -and $pages -ne 4) -or
                ($name -ne 'formal' -and $pages -notin @(1,2))) {
                throw "实际 $pages 页，请检查分页。正式版 4 页，送审版硕士 1 页、博士 2 页。"
            }
            $doc.ExportAsFixedFormat($tmp, 17)  # wdExportFormatPDF
            if ((Get-Item -LiteralPath $tmp).Length -lt 5) { throw 'PDF 为空' }
            if ($replace) {
                $backup = "$tmp.bak"
                [IO.File]::Replace($tmp, $dest, $backup)
                [IO.File]::Delete($backup)
            }
            else { [IO.File]::Move($tmp, $dest) }
            Write-Host "已导出 local/$name.pdf（$pages 页）"
        } catch {
            $failed = $true
            Write-Warning "$name 导出失败：$_"
        } finally {
            if ($doc) {
                $doc.Close(0)
                [void][Runtime.InteropServices.Marshal]::ReleaseComObject($doc)
            }
            if ([IO.File]::Exists($tmp)) { [IO.File]::Delete($tmp) }
        }
    }
} finally {
    if ($word) {
        $word.Quit(0)
        [void][Runtime.InteropServices.Marshal]::ReleaseComObject($word)
    }
}
Write-Host '请核对输出文件，并在 scutthesis.tex 选择封面。'
if ($failed) { exit 1 }
