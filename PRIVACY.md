# Newt privacy statement

Last updated 28 December 2026.

Newt is a file manager made by Fungusware. It runs on your computer. It sends nothing to Fungusware: no usage data, no crash reports, no file names, no file contents and no account details.

## What Newt keeps on your computer

Settings, saved connections, bookmarks, tabs and recent folders, in `%APPDATA%\Fungusware\Newt` on Windows and `~/.config/Fungusware/Newt` on Linux. Saved passwords and keys are encrypted. An Azure sign-in is remembered encrypted for your user (on Linux in the keyring; without a keyring it lasts until Newt closes). Sign out in the Azure dialog to remove it.

If you turn on Share settings, Newt also writes an encrypted file to the folder you choose. Whatever service syncs that folder (OneDrive, a NAS) holds that encrypted file.

## What Newt connects to

- **Servers and storage you set up** (SFTP, FTP, Windows shares, NFS, Amazon S3, Azure), to do what you ask. Their owners' privacy terms apply.
- **Microsoft**, only when you use the Azure features: signing in, listing your subscriptions and storage accounts, and reading and writing your files there. If you choose a storage account that needs it, Newt fetches its access key to connect.
- **GitHub**, to check for and download updates, in versions that have this feature. GitHub sees your IP address, as for any download. The daily check can be turned off in the Help menu.

## Removing your data

Delete the folder above. Uninstalling is described in the [README](README.md).

## Contact

[support.fungusware.com](https://support.fungusware.com)
