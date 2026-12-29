# Installs or updates Newt for the current user. No administrator rights needed.
#   irm https://raw.githubusercontent.com/Fungusware/Newt/main/install.ps1 | iex
& {
    $ErrorActionPreference = 'Stop'
    $from = if ($env:NEWT_URL) { $env:NEWT_URL } else { 'https://github.com/Fungusware/Newt/releases/latest/download' }
    $file = 'newt-windows-x64.zip'
    $dir = Join-Path $env:LOCALAPPDATA 'Programs\Newt'

    function Test-NewtRunning { [bool](Get-Process Newt -ErrorAction SilentlyContinue | Where-Object { -not $_.Path -or $_.Path -like "$dir\*" }) }
    if (Test-NewtRunning) { throw 'Newt is running. Close it, then run this again. If you just closed it, wait a minute.' }
    if ((Test-Path $dir) -and -not (Test-Path (Join-Path $dir 'Newt.exe'))) { throw "$dir exists and is not a Newt install. Move it away first." }

    $temp = Join-Path ([IO.Path]::GetTempPath()) "newt-install-$([guid]::NewGuid().ToString('n'))"
    New-Item -ItemType Directory $temp | Out-Null
    try {
        Write-Host 'Downloading Newt...'
        foreach ($name in $file, 'SHA256SUMS') {
            curl.exe -fsSL --retry 2 -o (Join-Path $temp $name) "$from/$name"
            if ($LASTEXITCODE) { throw "Could not download $name from $from" }
        }
        $line = Get-Content (Join-Path $temp 'SHA256SUMS') | Where-Object { $_ -match "\s$([regex]::Escape($file))$" }
        if (-not $line -or ($line -split '\s+')[0] -ne (Get-FileHash (Join-Path $temp $file) -Algorithm SHA256).Hash) { throw 'The download is damaged (checksum mismatch). Nothing was installed.' }

        Write-Host 'Installing...'
        New-Item -ItemType Directory -Force (Split-Path $dir) | Out-Null
        $new = "$dir.new"; $old = "$dir.old"
        Remove-Item $new, $old -Recurse -Force -ErrorAction SilentlyContinue
        Expand-Archive (Join-Path $temp $file) $new
        if (Test-NewtRunning) { throw 'Newt is running. Close it, then run this again. If you just closed it, wait a minute.' }
        if (Test-Path $dir) { Rename-Item $dir $old }
        # Antivirus can hold the freshly unzipped folder for a while, so keep trying for 30 seconds.
        for ($try = 1; ; $try++) {
            try { Rename-Item $new $dir; break }
            catch { if ($try -lt 30) { Start-Sleep 1; continue }; if (Test-Path $old) { Rename-Item $old $dir }; throw }
        }
        Remove-Item $old -Recurse -Force -ErrorAction SilentlyContinue

        $link = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path ([Environment]::GetFolderPath('Programs')) 'Newt.lnk'))
        $link.TargetPath = Join-Path $dir 'Newt.exe'
        $link.WorkingDirectory = $env:USERPROFILE
        $link.Save()
        Write-Host "Newt is installed. Start it from the Start menu, or run $dir\Newt.exe"
    }
    finally { Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue }
}
