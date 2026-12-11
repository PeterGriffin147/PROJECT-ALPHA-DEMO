<#
.SYNOPSIS
    PROJECT_ALPHA Demo v0.1 分卷合并脚本 / Reassemble the demo archive from release parts.

.DESCRIPTION
    从本目录读取全部 PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip.partNN 分卷，
    按序号合并为 PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip，并校验 SHA256。

    Reads every PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip.partNN file in this folder,
    concatenates them in order into PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip,
    then verifies the SHA256 checksum.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\join_parts.ps1
#>

$ErrorActionPreference = 'Stop'

$baseName = 'PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip'
$expected = '73C4971CC2F111A331ACD668C77CC821C108F2BF64B34F74F32EFB3B544E0005'
$expectedSize = 266970025

$here = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
$parts = @(Get-ChildItem -Path $here -Filter "$baseName.part*" -File | Sort-Object Name)

if ($parts.Count -eq 0) {
    Write-Host "未找到分卷文件 $baseName.part*。请把下载的全部分卷放在本脚本同一目录。" -ForegroundColor Red
    Write-Host "No parts found. Put all downloaded .part* files next to this script." -ForegroundColor Red
    exit 1
}

Write-Host ("找到 {0} 个分卷 / found {0} parts" -f $parts.Count)

$outPath = Join-Path $here $baseName
if (Test-Path $outPath) {
    Write-Host "已存在 $baseName，先删除再合并。Removing existing file."
    Remove-Item $outPath -Force
}

$out = [IO.File]::Create($outPath)
try {
    foreach ($p in $parts) {
        Write-Host ("  + {0}  ({1:N2} MB)" -f $p.Name, ($p.Length / 1MB))
        $in = [IO.File]::OpenRead($p.FullName)
        try { $in.CopyTo($out) } finally { $in.Close() }
    }
} finally {
    $out.Close()
}

$info = Get-Item $outPath
Write-Host ("合并完成 / joined: {0}  ({1:N0} bytes)" -f $info.Name, $info.Length)

$fail = $false
if ($info.Length -ne $expectedSize) {
    Write-Host ("大小不符：期望 {0}，实际 {1}" -f $expectedSize, $info.Length) -ForegroundColor Red
    $fail = $true
}

Write-Host "计算 SHA256 ... / computing SHA256 ..."
$hash = (Get-FileHash -Path $outPath -Algorithm SHA256).Hash
Write-Host ("SHA256: {0}" -f $hash)
if ($hash -ne $expected) {
    Write-Host ("校验失败：期望 {0}" -f $expected) -ForegroundColor Red
    Write-Host "Checksum mismatch — some part is missing or corrupted. Re-download the parts."
    $fail = $true
}

if ($fail) {
    Write-Host "结果：失败 / FAILED" -ForegroundColor Red
    exit 1
}

Write-Host "校验通过，现在可以解压并运行 PROJECT_ALPHA_Demo.exe。" -ForegroundColor Green
Write-Host "Checksum OK. Unzip and run PROJECT_ALPHA_Demo.exe." -ForegroundColor Green
