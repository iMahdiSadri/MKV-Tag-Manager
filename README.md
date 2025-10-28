# MKV Tag Manager

![Version](https://img.shields.io/badge/version-1.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Platform](https://img.shields.io/badge/platform-Windows-lightgrey.svg)

A powerful PowerShell-based tool for managing and editing metadata in MKV video files. Automatically fetch metadata from IMDb or manually edit tags for movies and TV series episodes.

## 🎯 Features

### ✨ Core Capabilities

- **📥 Automatic IMDb Integration**: Fetch complete metadata directly from IMDb using just an IMDb ID
  - Retrieves title, directors, writers, actors, genres, release date, and more
  - Automatically distinguishes between movies and TV episodes
  - Downloads and attaches cover art from IMDb
  
- **✏️ Manual Metadata Editing**: Interactive interface for manual metadata entry
  - Edit all metadata fields with current values displayed
  - Support for multiple values (directors, genres, etc.) separated by semicolons
  - Manually add actors with their character names
  
- **🖼️ Cover Art Management**: Attach custom cover art to MKV files
  - Download covers from any URL
  - Automatic resizing while maintaining aspect ratio (minimum 600px)
  - Support for JPG and PNG formats
  
- **⭐ Rating System**: Set and manage ratings from 0.0 to 5.0
  - Decimal precision support
  - Validation for rating values
  
- **📤 Export Metadata**: Extract existing metadata to XML files for backup
  
- **🗑️ Remove Metadata**: Clean tags, covers, or all metadata from MKV files
  
- **🧹 Cache Cleaner**: Clear Windows Explorer thumbnail cache to refresh cover art display

## 🚀 Quick Start

### Prerequisites

- Windows 10/11
- PowerShell 5.1 or later
- [MKVToolNix](https://mkvtoolnix.download/) installed in `mkvtoolnix` folder

### Installation

1. Download the latest release or clone this repository
2. Ensure MKVToolNix tools are in the `mkvtoolnix` folder:
   - `mkvpropedit.exe`
   - `mkvextract.exe`
   - `mkvinfo.exe`
3. The `icaros` folder contains Windows shell extensions for MKV file previews
4. Run any of the PowerShell scripts

### Basic Usage

#### Fetch Metadata from IMDb

```powershell
.\tagsFetcher.ps1 -mkvFiles "path\to\your\video.mkv"
```

Then enter your IMDb ID (e.g., `tt0111161` for The Shawshank Redemption).

#### Manual Metadata Editing

```powershell
.\tagsEditor.ps1 -mkvFiles "path\to\your\video.mkv"
```

#### Attach Cover Art

```powershell
.\coverAttacher.ps1 -mkvFiles "path\to\your\video.mkv" -coverArtUrl "https://example.com/cover.jpg"
```

#### Set Rating

```powershell
.\setRating.ps1 -mkvFiles "path\to\your\video.mkv"
```

#### Export Metadata

```powershell
.\tagsExtractor.ps1 -mkvFiles "path\to\your\video.mkv"
```

#### Remove Metadata

```powershell
.\tagsRemover.ps1 -mkvFiles "path\to\your\video.mkv"
```

## 📋 Supported Metadata Fields

The tool supports comprehensive metadata fields:

- **Basic Info**: Title, Release Date, Genre, Comment
- **Production**: Director(s), Writer(s), Editor(s)
- **Cast**: Actors with Character names
- **IDs**: IMDb ID, TMDB ID
- **Technical**: Encoder, Keywords, Rating
- **TV Series**: Series Title, Season Number, Episode Number
- **Cover Art**: Embedded cover images

## 🎬 Movie vs TV Series Support

The tool automatically detects and handles both movies and TV series:

- **Movies**: Standard metadata fields
- **TV Series Episodes**: 
  - Series title
  - Season number
  - Episode number
  - Episode title

## 🛠️ Advanced Features

### Metadata Storage

Metadata is stored according to the Matroska specification using XML format. The tool creates properly formatted tag files compatible with standard MKV utilities.

### Windows Explorer Integration

Included registry files (`FullDetails.reg` and `UnFullDetails.reg`) add detailed metadata columns to Windows Explorer for MKV files, allowing you to see all your metadata directly in the file explorer.

### Silent Mode

Some scripts support silent mode for automation:

```powershell
.\coverAttacher.ps1 -mkvFiles "file.mkv" -coverArtUrl "url" -silentMode $true
```

## 📁 Project Structure

```
MKV Tag Manager/
├── coverAttacher.ps1          # Attach cover art to MKV files
├── setRating.ps1              # Set rating (0-5)
├── tagsEditor.ps1            # Manual metadata editing interface
├── tagsElementCreator.ps1    # XML tag creation engine
├── tagsElementLoader.ps1     # Load existing metadata from MKV
├── tagsExtractor.ps1         # Export metadata to XML
├── tagsFetcher.ps1           # Fetch metadata from IMDb
├── tagsRemover.ps1           # Remove metadata/covers/tags
├── thumbCleaner.ps1          # Clear Windows thumbnail cache
├── mkvtoolnix/               # MKVToolNix utilities
├── icaros/                   # Windows shell extensions
├── icon/                     # Application icons
├── HtmlAgilityPack.dll       # HTML parsing library
└── Advanced Installer/       # Installer configuration files
```

## 🔧 Technical Details

### Dependencies

- **MKVToolNix**: Command-line tools for MKV file manipulation
- **HtmlAgilityPack**: .NET library for parsing IMDb HTML pages
- **Icaros**: Windows shell extensions for MKV thumbnail/preview support
- **PowerShell**: For script execution and automation

### Metadata Format

The tool uses Matroska-compliant XML format for metadata storage:

```xml
<Tags>
  <Tag>
    <Targets>
      <TargetTypeValue>50</TargetTypeValue>
    </Targets>
    <Simple>
      <Name>TITLE</Name>
      <String>Movie Title</String>
    </Simple>
  </Tag>
</Tags>
```

## 📝 Usage Examples

### Example 1: Adding Metadata to a Movie

```powershell
# Fetch from IMDb
.\tagsFetcher.ps1 -mkvFiles "C:\Movies\The_Matrix.mkv"
# Enter IMDb ID when prompted: tt0133093
```

### Example 2: Manual Editing for TV Episode

```powershell
.\tagsEditor.ps1 -mkvFiles "C:\TV\Breaking_Bad_S01E01.mkv"
# Follow interactive prompts for all fields
```

### Example 3: Batch Processing Multiple Files

```powershell
$files = Get-ChildItem "C:\Videos\" -Filter "*.mkv"
foreach ($file in $files) {
    .\setRating.ps1 -mkvFiles $file.FullName
}
```

## 🐛 Troubleshooting

### Cover Art Not Displaying

Run `thumbCleaner.ps1` to clear the Windows thumbnail cache, then refresh the folder.

### Tags Not Saving

Ensure MKVToolNix is properly installed and the executables are in the `mkvtoolnix` folder.

### IMDb Fetching Fails

Check your internet connection and verify the IMDb ID is correct. The tool validates URLs before fetching.

## 📜 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- **MKVToolNix** - For the excellent MKV manipulation tools
- **HtmlAgilityPack** - For HTML parsing capabilities
- **IMDb** - For providing metadata source

## 💡 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📮 Support

For issues, questions, or suggestions, please open an issue on the GitHub repository.

---

Made with ❤️ for MKV enthusiasts
