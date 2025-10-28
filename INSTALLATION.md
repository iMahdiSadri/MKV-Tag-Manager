# Installation Guide

Complete guide for installing and setting up MKV Tag Manager on your Windows system.

## System Requirements

- **Operating System**: Windows 10 or Windows 11
- **PowerShell**: Version 5.1 or later (included with Windows)
- **Disk Space**: ~50 MB for scripts and dependencies
- **Internet Connection**: Required for IMDb data fetching

## Step-by-Step Installation

### Method 1: Manual Installation (Recommended)

#### Step 1: Download or Clone

**Option A: Download ZIP**
1. Go to the [Releases](https://github.com/yourusername/mkv-tag-manager/releases) page
2. Download the latest `MKV-Tag-Manager-v1.0.0.zip`
3. Extract to your desired location (e.g., `C:\MKV Tag Manager`)

**Option B: Clone with Git**
```powershell
git clone https://github.com/yourusername/mkv-tag-manager.git "C:\MKV Tag Manager"
```

#### Step 2: Install MKVToolNix

1. Download MKVToolNix from: https://mkvtoolnix.download/downloads.html
2. Extract the MKVToolNix folder
3. Copy the following files to the `mkvtoolnix` folder in your MKV Tag Manager directory:
   - `mkvpropedit.exe`
   - `mkvextract.exe`
   - `mkvinfo.exe`

Your structure should look like:
```
MKV Tag Manager/
├── mkvtoolnix/
│   ├── mkvpropedit.exe  ← Required
│   ├── mkvextract.exe   ← Required
│   └── mkvinfo.exe      ← Required
└── ... (other files)
```

#### Step 3: Verify Installation

Open PowerShell and run:

```powershell
cd "C:\MKV Tag Manager"
.\mkvtoolnix\mkvpropedit.exe --version
```

You should see the version number if installation is correct.

#### Step 4: Adjust PowerShell Execution Policy (If Needed)

If you encounter "execution of scripts is disabled" error:

1. Open PowerShell as Administrator
2. Run:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Method 2: Using Installer (Advanced)

If you have the compiled installer:

1. Download `MKV_Tag_Manager_Setup.exe`
2. Run the installer
3. Follow the installation wizard
4. The installer will set up everything automatically

**Note**: Installer may require administrator privileges.

## Optional Setup

### Windows Explorer Integration

To enable detailed metadata columns in Windows Explorer:

1. Right-click on `FullDetails.reg` in the `Advanced Installer` folder
2. Select "Merge"
3. Click "Yes" to confirm
4. Restart Windows Explorer or log out and back in

To revert:
1. Run `UnFullDetails.reg` with the same steps

### Creating Desktop Shortcuts

You can create shortcuts to commonly used scripts:

1. Right-click on desktop → New → Shortcut
2. Browse to the script (e.g., `tagsFetcher.ps1`)
3. Name the shortcut
4. Right-click shortcut → Properties → Set "Start in" to the script directory

## Verification

Test your installation:

```powershell
cd "C:\MKV Tag Manager"

# Test tagsFetcher
.\tagsFetcher.ps1 -mkvFiles "test.mkv"
# If no errors appear (except file not found), installation is successful

# Check script syntax
Get-Content .\tagsFetcher.ps1 -ErrorAction SilentlyContinue
```

## Troubleshooting Installation

### Issue: "Execution of scripts is disabled"

**Solution**: Adjust PowerShell execution policy (see Step 4 above)

### Issue: "mkvpropedit is not recognized"

**Solution**: 
- Ensure MKVToolNix files are in `mkvtoolnix` folder
- Check that all three executables are present
- Verify file paths are correct

### Issue: "HtmlAgilityPack.dll not found"

**Solution**: 
- Ensure `HtmlAgilityPack.dll` is in the root directory
- Re-download if file is missing or corrupted

### Issue: Cover art not displaying in Explorer

**Solution**: 
- Install Icaros from the `icaros` folder
- Run `thumbCleaner.ps1` to clear cache
- Restart File Explorer

## Updating

To update MKV Tag Manager:

1. Back up any custom modifications
2. Download the latest release
3. Replace old files with new ones
4. Keep your `mkvtoolnix` folder intact

## Uninstalling

### Manual Uninstall

1. Delete the `MKV Tag Manager` folder
2. Run `UnFullDetails.reg` to remove registry entries (optional)
3. Clear PowerShell profile if you added custom functions

### Using Installer

1. Go to Control Panel → Programs
2. Find "MKV Tag Manager"
3. Click Uninstall
4. Follow the wizard

## Post-Installation

After installation, you might want to:

1. **Read the [README.md](README.md)** for basic usage
2. **Check [USAGE_EXAMPLES.md](USAGE_EXAMPLES.md)** for examples
3. **Try processing a test file** to ensure everything works
4. **Configure Windows Explorer** for better MKV file previews

## Getting Help

- 📖 Read the [README.md](README.md)
- 💡 Check [USAGE_EXAMPLES.md](USAGE_EXAMPLES.md)
- 🐛 Open an [issue](https://github.com/yourusername/mkv-tag-manager/issues)
- 💬 Join discussions in [GitHub Discussions](https://github.com/yourusername/mkv-tag-manager/discussions)

## Next Steps

Once installed, you can:

- [Add metadata to your first MKV file](USAGE_EXAMPLES.md#example-1-adding-metadata-to-a-movie-from-imdb)
- [Learn about manual editing](USAGE_EXAMPLES.md#example-2-manual-editing-for-custom-metadata)
- [Try batch processing](USAGE_EXAMPLES.md#example-7-process-all-mkv-files-in-a-folder)

Happy tagging! 🎬
