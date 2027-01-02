# Newt

A two-panel file manager for Windows and Linux, with local drives and servers side by side. Free for personal use.

![Newt, dark theme](images/newt-dark.png)

## Install

One line downloads the latest version, checks it and installs it for your user. No administrator or root rights needed.

**Windows 10 or 11** (PowerShell):

```powershell
irm https://raw.githubusercontent.com/Fungusware/Newt/main/install.ps1 | iex
```

**Linux** (64-bit Intel/AMD or ARM, with a desktop):

```sh
curl -fsSL https://raw.githubusercontent.com/Fungusware/Newt/main/install.sh | sh
```

Newt says when there is a newer version and can update itself (Help > Check for updates). Running the same line again also updates; close Newt first. To read a script before you run it, open its address in a browser.

### By hand

Get a file from the [Releases page](https://github.com/Fungusware/Newt/releases/latest):

| File | For |
|---|---|
| `newt-windows-x64.zip` | Windows. Unzip anywhere and run `Newt.exe`. |
| `newt-linux-x64.tar.gz` | Linux, Intel/AMD. Unpack into a new folder and run `sh install.sh`. |
| `newt-linux-arm64.tar.gz` | Linux, 64-bit ARM. Same as above. |

Everything Newt needs is included; there is no .NET to install. The files are not code signed, so Windows may warn about a zip you downloaded in a browser.

## What it does

- Two panels with tabs, bookmarks, breadcrumbs, quick filter and keyboard shortcuts in the Norton Commander and Servant Salamander tradition.
- Copy, move and delete in the background. Anything destructive asks first.
- Servers next to local drives: SFTP, FTP and FTPS, Windows shares (SMB), NFS, Amazon S3 and Azure Blob Storage, with an Azure sign-in browser.
- Viewer and quick view, find, batch rename, folder compare, checksums, archives as folders (7z, rar, zip, tar, cab, iso and many more, with passwords), using the included 7-Zip.
- Drag and drop and clipboard with Windows Explorer, and Explorer's right-click menu.
- Light, dark and other themes.
- Optionally shares saved connections and bookmarks between your computers through a folder you choose, encrypted with a passphrase.

![Newt, light theme](images/newt-light.png)

Press **F1** in Newt for the keys.

## Good to know

- Saved passwords are encrypted for your Windows user. On Linux they are encrypted with a key file only your user can read.
- The Azure sign-in page calls the app "Microsoft Azure CLI". That is expected for now.
- Settings are in `%APPDATA%\Fungusware\Newt` on Windows and `~/.config/Fungusware/Newt` on Linux.

## Uninstall

Close Newt first. Your settings stay unless you delete the folder above.

Windows (PowerShell):

```powershell
Remove-Item -Recurse "$env:LOCALAPPDATA\Programs\Newt", "$([Environment]::GetFolderPath('Programs'))\Newt.lnk"
```

Linux:

```sh
data="${XDG_DATA_HOME:-$HOME/.local/share}"
rm -rf "$data/newt" "$data/applications/newt.desktop"
```

## Licence

Free for personal, non-commercial use. For use in a business or organisation, [ask us](https://support.fungusware.com). See [LICENSE.txt](LICENSE.txt).
Third-party components are listed in [THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt).

This repository only carries the releases. Problems and ideas: [open an issue](https://github.com/Fungusware/Newt/issues).
