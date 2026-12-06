# Enable TLSv1.2 for compatibility with older clients
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor [System.Net.SecurityProtocolType]::Tls12

Write-Host ""
Write-Host "AMDI by ClaususOrbis" -ForegroundColor Yellow
Write-Host ""

$DateVar = Get-Date -Format 'yyyyMMddHHmmss'
$DownloadR = 'https://github.com/ClaususOrbis/haste/releases/download/waste/release?v=' + $DateVar
$Download7z = 'https://claususorbis.github.io/haste/7za.exe'
$Local7z = '$env:ProgramData\AMDI\7za.exe'

$TempPath = "$env:TEMP\SURNQQ"

$FilePathR = "$TempPath\release.7z"
$FilePath7z = "$TempPath\7za.exe"

$cmd = if ($args.Count -gt 0) { $args[0] } else { $null }

function Invoke-DefaultProtocol {
    param(
        [string] $FilePathB,
		[string] $FilePathBat
    )

    if (Test-Path -Path $TempPath) {
        Remove-Item -Path $TempPath -Recurse -Force *>$null
    }
    New-Item -Path $TempPath -ItemType Directory *>$null

    try {
        Invoke-WebRequest -Uri $DownloadR -UseBasicParsing -OutFile $FilePathR
		if (Test-Path -LiteralPath $Local7z -PathType Leaf) {
			Copy-Item -LiteralPath $Local7z -Destination $FilePath7z -Force
		}
		else {
			Invoke-WebRequest -Uri $Download7z -UseBasicParsing -OutFile $FilePath7z
		}
    } catch {
        Write-Error $_
        exit 1
    }

    try {
        & $FilePath7z e -paqSWdeFR $FilePathR -o"$TempPath\" *>$null
    } catch {
        Write-Error $_
        exit 1
    }

    try {
        certutil -decode $FilePathB $FilePathBat *>$null
    } catch {
        Write-Error $_
        exit 1
    }

    if (Test-Path $FilePathBat) {
        Start-Process $FilePathBat -Wait
        Start-Sleep -Seconds 2
        Remove-Item -Path $TempPath -Recurse -Force *>$null
    }
}

if ($cmd -eq 'auto') {
	# Promptless
	Write-Host "Promptless Protocol"
    Invoke-DefaultProtocol -FilePathB "$TempPath\0.b64" -FilePathBat "$TempPath\auto.bat"

} elseif ($cmd -eq 'enable-service') {
    # Enable service
    Write-Host "Enabling Service"
    Invoke-DefaultProtocol -FilePathB "$TempPath\e.b64" -FilePathBat "$TempPath\e.bat"

} elseif ($cmd -eq 'disable-service') {
    # Disable service
    Write-Host "Disabling Service"
    Invoke-DefaultProtocol -FilePathB "$TempPath\d.b64" -FilePathBat "$TempPath\d.bat"

} else {
	# Default protocol
    Write-Host "Default Protocol"
    Invoke-DefaultProtocol -FilePathB "$TempPath\0.b64" -FilePathBat "$TempPath\0.bat"
}

Write-Host ""
Write-Host "Success!" -ForegroundColor Green
Write-Host ""
