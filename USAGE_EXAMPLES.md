# Usage Examples

This document provides detailed examples of how to use MKV Tag Manager in various scenarios.

## Table of Contents

- [Basic Usage](#basic-usage)
- [Advanced Scenarios](#advanced-scenarios)
- [Batch Processing](#batch-processing)
- [Troubleshooting Examples](#troubleshooting-examples)

## Basic Usage

### Example 1: Adding Metadata to a Movie from IMDb

This is the most common use case - fetching all metadata automatically from IMDb.

```powershell
# Navigate to your script directory
cd "C:\MKV Tag Manager"

# Run the fetcher script
.\tagsFetcher.ps1 -mkvFiles "C:\Movies\The_Matrix.mkv"

# When prompted, enter the IMDb ID:
# tt0133093
```

**What happens:**
1. Script fetches data from IMDb
2. Downloads cover art
3. Extracts all available metadata
4. Shows you a summary
5. Asks for confirmation

**Output fields:**
- Title: "The Matrix"
- Directors: Lana Wachowski; Lilly Wachowski
- Writers: Lilly Wachowski; Lana Wachowski
- Genres: Action; Sci-Fi
- Actors with character names
- Release date, rating, etc.

### Example 2: Manual Editing for Custom Metadata

When you want full control over the metadata:

```powershell
.\tagsEditor.ps1 -mkvFiles "C:\Movies\Custom_Movie.mkv"
```

**Interactive prompts:**
```
Is this an Episode of a TV Series? [y] or [Enter]
Movie Title [Current Value if exists]:
Directors [Current Value]:
Writers [Current Value]:
Genres [Current Value]:
Release Date {Year-Month-Day} [Current Value]:
...
```

**Tips:**
- Press Enter to keep existing values
- Use semicolons for multiple values: `Action; Thriller; Drama`
- Leave fields empty to preserve existing data

## Advanced Scenarios

### Example 3: Processing a TV Series Episode

For TV series, additional fields are available:

```powershell
.\tagsEditor.ps1 -mkvFiles "C:\TV\Breaking_Bad\S01E01.mkv"
```

**Episodes will prompt for:**
- TV Series Name
- Season Number
- Episode Number
- Episode Title

### Example 4: Adding Custom Cover Art

Attach your own cover image:

```powershell
# From URL
.\coverAttacher.ps1 -mkvFiles "C:\Movies\Movie.mkv"
# Enter URL when prompted

# Or in silent mode
.\coverAttacher.ps1 `
  -mkvFiles "C:\Movies\Movie.mkv" `
  -coverArtUrl "https://example.com/custom-cover.jpg" `
  -silentMode $true
```

**Supported formats:** JPG, PNG  
**Auto-resize:** Minimum 600px, maintains aspect ratio

### Example 5: Setting Rating Only

Quick rating update without changing other metadata:

```powershell
.\setRating.ps1 -mkvFiles "C:\Movies\Movie.mkv"
```

**Rating range:** 0.0 to 5.0 with up to 2 decimals  
**Examples:** `4.5`, `3.2`, `0.0`, `5.0`

### Example 6: Extracting Metadata for Backup

Save existing metadata to XML file:

```powershell
.\tagsExtractor.ps1 -mkvFiles "C:\Movies\Movie.mkv"
```

**Output:** `Movie.xml` in the same directory as the MKV file

## Batch Processing

### Example 7: Process All MKV Files in a Folder

Add ratings to an entire movie collection:

```powershell
$movies = Get-ChildItem "C:\Movies\" -Filter "*.mkv" -Recurse

foreach ($movie in $movies) {
    Write-Host "Processing: $($movie.Name)"
    .\setRating.ps1 -mkvFiles $movie.FullName
}
```

### Example 8: Remove All Tags from Multiple Files

Clean metadata from a batch of files:

```powershell
$files = Get-ChildItem "C:\Videos\" -Filter "*.mkv"

foreach ($file in $files) {
    # Use silent mode to avoid prompts
    .\tagsRemover.ps1 -mkvFiles $file.FullName -removerFlag "T" -silentMode $true
}
```

### Example 9: Batch IMDb Fetching

Automate metadata fetching for a collection:

```powershell
$moviePaths = @(
    @{File="C:\Movies\Movie1.mkv"; IMDB="tt0133093"},
    @{File="C:\Movies\Movie2.mkv"; IMDB="tt0111161"},
    @{File="C:\Movies\Movie3.mkv"; IMDB="tt0068646"}
)

foreach ($movie in $moviePaths) {
    Write-Host "Processing: $($movie.File)"
    # Note: This requires modifying the script to accept IMDb ID as parameter
    # Or use automation tools to simulate keyboard input
}
```

## Troubleshooting Examples

### Example 10: Refresh Cover Art Display

If covers aren't showing in Windows Explorer:

```powershell
# Clean the thumbnail cache
.\thumbCleaner.ps1

# Then manually refresh the folder or restart File Explorer
```

### Example 11: Remove Only Covers, Keep Tags

Selective removal:

```powershell
.\tagsRemover.ps1 -mkvFiles "C:\Movies\Movie.mkv"
# Choose option: C

# Or in silent mode:
.\tagsRemover.ps1 -mkvFiles "C:\Movies\Movie.mkv" -removerFlag "C" -silentMode $true
```

### Example 12: Edit After IMDb Fetch

Fetch from IMDb, then make corrections:

```powershell
# Step 1: Fetch from IMDb
.\tagsFetcher.ps1 -mkvFiles "C:\Movies\Movie.mkv"

# Step 2: If you want to edit, press 'E' when prompted
# Or run the editor:
.\tagsEditor.ps1 -mkvFiles "C:\Movies\Movie.mkv"
```

### Example 13: Extract, Edit, and Reapply Metadata

Create a backup, edit it, then apply:

```powershell
# 1. Extract
.\tagsExtractor.ps1 -mkvFiles "C:\Movies\Movie.mkv"

# 2. Edit Movie.xml manually with a text editor

# 3. Apply the edited tags
mkvpropedit -q "C:\Movies\Movie.mkv" --tags all:"C:\Movies\Movie.xml"
```

## Pro Tips

### Tip 1: Script Path Handling

Always use full paths when calling from other locations:

```powershell
$scriptPath = "C:\MKV Tag Manager"
& "$scriptPath\tagsFetcher.ps1" -mkvFiles "C:\Movies\Movie.mkv"
```

### Tip 2: Error Handling in Batch

Add error handling for batch operations:

```powershell
$movies = Get-ChildItem "C:\Movies\" -Filter "*.mkv"

foreach ($movie in $movies) {
    try {
        .\tagsFetcher.ps1 -mkvFiles $movie.FullName
    }
    catch {
        Write-Warning "Failed to process: $($movie.Name)"
    }
}
```

### Tip 3: PowerShell Profile Automation

Add shortcuts to your PowerShell profile:

```powershell
# Add to $PROFILE
function Add-MKVMetadata {
    param([string]$FilePath, [string]$IMDB)
    & "C:\MKV Tag Manager\tagsFetcher.ps1" -mkvFiles $FilePath
}

# Then use: Add-MKVMetadata "Movie.mkv" "tt0133093"
```

## Common Patterns

### Pattern: Update Collection Metadata

```powershell
# 1. Remove all existing tags
$movies = Get-ChildItem "C:\Movies\" -Filter "*.mkv"
$movies | ForEach-Object {
    .\tagsRemover.ps1 -mkvFiles $_.FullName -removerFlag "T" -silentMode $true
}

# 2. Add new metadata
$movies | ForEach-Object {
    .\tagsFetcher.ps1 -mkvFiles $_.FullName
}
```

### Pattern: Verify Metadata

```powershell
# Extract and inspect
.\tagsExtractor.ps1 -mkvFiles "C:\Movies\Movie.mkv"
Get-Content "C:\Movies\Movie.xml"
```

## Need More Help?

- Check the main [README.md](README.md) for basic information
- See [CHANGELOG.md](CHANGELOG.md) for recent changes
- Open an issue on GitHub for bugs or questions
