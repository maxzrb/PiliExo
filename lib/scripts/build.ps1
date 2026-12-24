param(
    [string]$Arg = ''
)

try {
    & (Join-Path $PSScriptRoot 'verify_readme.ps1')
    if ([string]::IsNullOrWhiteSpace($Arg) -or $Arg -eq 'android') {
        & (Join-Path $PSScriptRoot 'verify_android_plugins.ps1')
    }
    $versionName = $null
    $releaseBuild = $null
    $androidVersionCode = $null

    $commitHash = (git rev-parse HEAD).Trim()

    $originalContent = Get-Content -Path 'pubspec.yaml' -Encoding UTF8
    $updatedContent = foreach ($line in $originalContent) {
        if ($line -match '^\s*version:\s*(\d{2}\.\d{1,2}\.\d{1,2})\+(\d+)') {
            $versionName = $matches[1]
            $releaseBuild = [int]$matches[2]
            "version: $versionName+$releaseBuild"
        }
        else {
            $line
        }
    }

    if ($null -eq $versionName -or $null -eq $releaseBuild -or $releaseBuild -lt 1) {
        throw 'version must use YY.M.D+build format, for example 26.8.28+1'
    }

    $versionPropertiesPath = Join-Path 'android' 'version.properties'
    if (-not (Test-Path -LiteralPath $versionPropertiesPath -PathType Leaf)) {
        throw "missing Android version properties: $versionPropertiesPath"
    }
    foreach ($line in (Get-Content -Path $versionPropertiesPath -Encoding UTF8)) {
        if ($line -match '^\s*versionCode\s*=\s*(\d+)\s*$') {
            $androidVersionCode = [int]$matches[1]
            break
        }
    }
    if ($null -eq $androidVersionCode -or $androidVersionCode -lt 1) {
        throw "android/version.properties must define a positive versionCode"
    }

    $originalText = [string]::Join([Environment]::NewLine, $originalContent)
    $updatedText = [string]::Join([Environment]::NewLine, $updatedContent)
    if ($originalText -ne $updatedText) {
        # 只有版本确实变化时才写回，避免预构建脚本破坏 pubspec 的编码和换行。
        [System.IO.File]::WriteAllText('pubspec.yaml', $updatedText, [System.Text.UTF8Encoding]::new($false))
    }

    $buildTime = [int]([DateTimeOffset]::Now.ToUnixTimeSeconds())

    $data = @{
        'pili.name' = $versionName
        'pili.code' = $androidVersionCode
        'pili.releaseBuild' = $releaseBuild
        'pili.hash' = $commitHash
        'pili.time' = $buildTime
    }

    # 只嵌入当前版本的公开说明，本地构建缺少对应文件时仍可联网查询。
    $notesPath = "version/release-notes-v$versionName.$releaseBuild.md"
    if (Test-Path -LiteralPath $notesPath -PathType Leaf) {
        # Windows 下多行文本不能直接传入 Dart 编译器的命令行。
        $notes = (Get-Content -LiteralPath $notesPath -Raw -Encoding UTF8).Trim()
        $data['pili.releaseNotesBase64'] = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($notes))
    }

    $data | ConvertTo-Json -Compress | Out-File 'pili_release.json' -Encoding UTF8

    if ($env:GITHUB_ENV) {
        Add-Content -Path $env:GITHUB_ENV -Value "version=$versionName+$releaseBuild"
    }
}
catch {
    Write-Error "Prebuild Error: $($_.Exception.Message)"
    exit 1
}
