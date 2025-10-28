# Define the path to the thumbnails cache directory
$thumbCachePath = "$env:LOCALAPPDATA\Microsoft\Windows\Explorer"

# Get all files in the directory that match the thumbnail cache pattern
$thumbCacheFiles = Get-ChildItem -Path $thumbCachePath -Filter "thumbcache_*.db"

# Check if any thumbnail cache files were found
if ($thumbCacheFiles) {
    # Delete each thumbnail cache file
    foreach ($file in $thumbCacheFiles) {
        try {
            Remove-Item -Path $file.FullName -Force
            Write-Output "Deleted: $($file.FullName)"
        } catch {
            Write-Output "Failed to delete: $($file.FullName) - $($_.Exception.Message)"
        }
    }
    Write-Output "Thumbnail cache deletion complete."
} else {
    Write-Output "No thumbnail cache files found."
}