param (

  $mkvFiles,
  $removerFlag,
  [bool]$silentMode

)

# Set Console to UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Get every MKV files in $mkvFiles
$mkvs = Get-ChildItem -Path $mkvFiles -Filter "*.mkv" -Recurse

# To ensure that MKV files are exist
if ($mkvs.Count -eq 0) {
	
    Write-Output "No MKV files found." -ForegroundColor Red
	Start-Sleep -Seconds 2
    exit
	
}

function Remove-Tags {
	
	foreach ($filePath in $mkvs) {
		
		# Write out MKV Name that is Processing
		$mkvName = $filePath.Name
		if (!$silentMode) { Write-Host "Removing Tags from: " -NoNewline -ForegroundColor Blue }
		if (!$silentMode) { Write-Host "$mkvName" -ForegroundColor DarkCyan }
		
		# Get MKV File Path
		$mkvFile = $filePath.FullName
		
		# Get MKV Title from Segment info
		$mkvinfoOutput = mkvinfo -c "$mkvFile"
		$titleLine = $mkvInfoOutput | Select-String -Pattern "Title:" -CaseSensitive:$false
		$title = $titleLine.Line -replace '^.*Title:\s*', ''
		
		# Remove the existing title
		if ($title) {
			
			if (!$silentMode) { Write-Host "Removing Title... [$title]" -ForegroundColor Blue }
			mkvpropedit -q $mkvFile --edit info --delete title
			
		} else {
			
			if (!$silentMode) { Write-Host "No Title found in the segment info." -ForegroundColor Magenta }
			
		}
		
		# Get Tags from MKV
		$tagsContent = mkvextract $mkvFile tags
		
		# Remove all the existing Tags
		if ($tagsContent) {
			
			if (!$silentMode) { Write-Host "Removing All Tags..." -ForegroundColor Blue }
			mkvpropedit -q -t all: $mkvFile
			
		} else {
			
			if (!$silentMode) { Write-Host "No Tags found in the MKV Metadata." -ForegroundColor Magenta }
			
		}
		
	}
	
}

function Remove-Covers {
	
	foreach ($filePath in $mkvs) {
		
		# Write out MKV Name that is Processing
		$mkvName = $filePath.Name
		if (!$silentMode) { Write-Host "Removing Cover from: " -NoNewline -ForegroundColor Blue }
		if (!$silentMode) { Write-Host "$mkvName" -ForegroundColor DarkCyan }
		
		# Get MKV File Path
		$mkvFile = $filePath.FullName
		
		# Removing possible Cover Arts
		mkvpropedit -q $mkvFile --delete-attachment mime-type:image/jpeg
		mkvpropedit -q $mkvFile --delete-attachment mime-type:image/png
		
	}
	
}

if (!$silentMode){
	
	Write-Host
	Write-Host "Insert (T)" -NoNewline -ForegroundColor White
	Write-Host " to Remove Title and Tags"
	Write-Host
	Write-Host "Insert (C)" -NoNewline -ForegroundColor White
	Write-Host " to Remove Covers"
	Write-Host
	Write-Host "Insert (A)" -NoNewline -ForegroundColor White
	Write-Host " to Remove All Tags and Covers"
	Write-Host
	Write-Host "Press (Enter)"-NoNewline -ForegroundColor White
	Write-Host " to Exit"
	Write-Host
	$removerFlag = Read-Host
	
}

 do {
	 
    if ($removerFlag  -eq "") {
		
		Write-Host "Closed" -ForegroundColor Magenta
		Start-Sleep -Seconds 2
		Exit
	  
    } elseif ($removerFlag -eq "A" -or $removerFlag -eq "a") {
		
		Remove-Tags
		Remove-Covers
		Write-Host "Done." -ForegroundColor Green
		Start-Sleep -Seconds 2
		break
		Exit
	  
    } elseif ($removerFlag -eq "C" -or $removerFlag -eq "c") {
		
		Remove-Covers
		Write-Host "Done." -ForegroundColor Green
		Start-Sleep -Seconds 2
		break
		Exit
	  
    } elseif ($removerFlag -eq "T" -or $removerFlag -eq "t") {
		
		Remove-Tags
		Write-Host "Done." -ForegroundColor Green
		Start-Sleep -Seconds 2
		break
		Exit
	  
    } else {
			
      Write-Host "Invalid input." -ForegroundColor Red
	  $removerFlag = Read-Host "Choose between (T), (C) or (A) Otherwise Press (Enter) to Exit"
	  
    }
	
  } while ($true)