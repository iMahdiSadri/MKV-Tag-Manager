# MKV Tag Manager - Project Summary

## 📌 What is this project?

**MKV Tag Manager** is a comprehensive PowerShell-based tool for managing metadata in MKV video files. It allows you to add, edit, and remove metadata including titles, actors, directors, genres, cover art, and more - either manually or automatically from IMDb.

## 🎯 Key Features

- ✅ **Automated IMDb Integration**: Fetch complete metadata with just an IMDb ID
- ✏️ **Manual Metadata Editing**: Interactive editing interface with current values displayed
- 🖼️ **Cover Art Management**: Download and attach custom cover images
- ⭐ **Rating System**: Set ratings from 0.0 to 5.0
- 🗑️ **Metadata Management**: Export, remove, or clean tags
- 📺 **TV Series Support**: Handles both movies and TV episodes
- 🎨 **Windows Integration**: Detailed metadata display in Windows Explorer

## 📁 Project Structure

### Scripts (PowerShell)
- `tagsFetcher.ps1` - Fetch metadata from IMDb automatically
- `tagsEditor.ps1` - Manual metadata editing interface
- `coverAttacher.ps1` - Attach cover art to MKV files
- `setRating.ps1` - Set rating (0-5)
- `tagsExtractor.ps1` - Export metadata to XML
- `tagsRemover.ps1` - Remove metadata/covers/tags
- `thumbCleaner.ps1` - Clear Windows thumbnail cache
- `tagsElementCreator.ps1` - XML generation engine
- `tagsElementLoader.ps1` - Load existing metadata

### Support Files
- `mkvtoolnix/` - MKV manipulation tools
- `icaros/` - Windows shell extensions
- `icon/` - Application icons
- `HtmlAgilityPack.dll` - HTML parsing library
- `Advanced Installer/` - Installer configuration

### Documentation
- `README.md` - Main documentation
- `INSTALLATION.md` - Installation guide
- `USAGE_EXAMPLES.md` - Detailed usage examples
- `CONTRIBUTING.md` - Contribution guidelines
- `CHANGELOG.md` - Version history
- `SECURITY.md` - Security policy
- `CREDITS.md` - Credits and acknowledgments

## 🚀 Quick Start

1. **Install**: Download/clone the repository and install MKVToolNix
2. **Use**: Run any script to manage metadata
3. **Fetch**: Use `tagsFetcher.ps1` with an IMDb ID
4. **Edit**: Use `tagsEditor.ps1` for manual editing
5. **Enjoy**: Your MKV files now have rich metadata!

## 📊 Technical Stack

- **Language**: PowerShell
- **Platform**: Windows 10/11
- **Dependencies**:
  - MKVToolNix (MKV manipulation)
  - HtmlAgilityPack (HTML parsing)
  - Icaros (Windows integration)
  
## 🎬 Use Cases

1. **Movie Library Management**: Organize your movie collection with rich metadata
2. **Media Server Setup**: Prepare metadata for Plex, Jellyfin, etc.
3. **Archive Organization**: Add detailed information to archived content
4. **Personal Collection**: Keep detailed records of your media library

## 🔄 Workflow

1. **Input**: MKV file + IMDb ID (or manual entry)
2. **Process**: Scripts extract/create/apply metadata
3. **Storage**: Metadata stored in Matroska-compliant XML format
4. **Output**: MKV file with embedded metadata

## 📈 Project Status

- **Version**: 1.0.0
- **Status**: Stable release
- **License**: MIT
- **Platform**: Windows

## 🤝 Contributing

Contributions welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## 📜 License

MIT License - See [LICENSE](LICENSE) file for details.

---

**Built for MKV enthusiasts who value organized media libraries** 🎬✨
