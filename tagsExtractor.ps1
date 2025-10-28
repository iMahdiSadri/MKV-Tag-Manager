param (

	$mkvFiles

)

# Get every MKV files in $mkvFiles
$mkvs = Get-ChildItem -Path $mkvFiles -Filter "*.mkv" -Recurse

# To ensure that MKV files are exist
if ($mkvs.Count -eq 0) {
	
    Write-Warning "No MKV files found."
	Start-Sleep -Seconds 2
    exit
	
} else {
	
	Write-Host "Exporting Tags as a XML file next to the MKV file..." -ForegroundColor Blue
	$directoryPath = (Get-Item $mkvFiles).Directory.FullName
	$mkvName = [System.IO.Path]::GetFileNameWithoutExtension($mkvFiles)
	$xmlOutput = Join-Path $directoryPath "$mkvName.xml"
	mkvextract $mkvFiles tags $xmlOutput
	Write-Host "Done." -ForegroundColor Green
	Start-Sleep -Seconds 1
	
}