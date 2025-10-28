param (

	$mkvFiles

)

# Set Console to UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Load HtmlAgilityPack
$HtmlAgilityPack = Join-Path $PSScriptRoot "HtmlAgilityPack.dll"
Add-Type -Path $HtmlAgilityPack

# Get The IMDb ID
$imdb = Read-Host "Insert an IMDb ID {Like = tt0095765} or (X) to Exit"

# Function to check the URL status
function Check-UrlStatus {
    param (
        [string]$url
    )
    try {
        $response = Invoke-WebRequest -Uri $url -Method Head -ErrorAction Stop
        return $response.StatusCode
    } catch {
        return $_.Exception.Response.StatusCode
    }
}

# Check the ID and URL status
 do {
	 
	 $mainPageUrl = "https://www.imdb.com/title/$imdb/"
	 $fullCastUrl = "https://www.imdb.com/title/$imdb/fullcredits"
	 $statusCode = Check-UrlStatus -url $mainPageUrl
	 
    if ($imdb -eq "") {
		
		Write-Host "You Can't ignore The ID and Leave it Empty!" -ForegroundColor Red
		$imdb = Read-Host "Insert an IMDb ID {Like = tt0095765}"
	  
    } elseif ($imdb -eq "x" -or $imdb -eq "X") {
		
		Write-Host "Closed" -ForegroundColor Magenta
		Start-Sleep -Seconds 1
		Exit
		
	} elseif ($statusCode -ne 200) {
		
		Write-Host "URL is not Responsive. Status Code: $statusCode"
		Write-Host " - Please Check the IMDb ID and Try Again or Insert (X) to Exit - " -ForegroundColor Yellow
		$imdb = Read-Host "Insert an IMDb ID {Like = tt0095765}"
	  
    } else {
		
		break
		
	}
	
  } while ($true)
  
# Get the Media Encoder Name
$encodedBy = Read-Host "Insert ENCODER Name Or ignore it by (Enter)"

# Download the content with error handling
try {
    $mainHtmlContent = Invoke-WebRequest -Uri $mainPageUrl -UseBasicParsing -TimeoutSec 60
} catch {
    Write-Error "Failed to download main page content from $mainPageUrl. Error: $_"
    return
}

try {
    $webClient = New-Object System.Net.WebClient
    $fullCastHtmlContent = $webClient.DownloadString($fullCastUrl)
} catch {
    Write-Error "Failed to download full cast content from $fullCastUrl. Error: $_"
    return
}

# Load the content
$mainPageHtmlDocument = New-Object HtmlAgilityPack.HtmlDocument
$mainPageHtmlDocument.LoadHtml($mainHtmlContent.Content)
$fullCasthtmlDocument = New-Object HtmlAgilityPack.HtmlDocument
$fullCasthtmlDocument.LoadHtml($fullCastHtmlContent)

# Extract the JSON data using XPath from Main Page
$jsonNode = $mainPageHtmlDocument.DocumentNode.SelectSingleNode('//*[@id="__NEXT_DATA__"]')
$jsonData = $jsonNode.InnerText

# Preprocess JSON data to remove or rename duplicate keys
$jsonData = $jsonData -replace '"search_main_advanced_search_refiner_genderidentity_option_Other"', '"search_main_advanced_search_refiner_genderidentity_option_Other_1"'

# Convert JSON data of Full Cast Page to PowerShell object
$jsonObject = $jsonData | ConvertFrom-Json

# Function to extract data from a specific section in Full Cast Page (HTML)
function Get-Credits {
    param (
        [string]$sectionId
    )
    $section = $fullCasthtmlDocument.DocumentNode.SelectNodes("//h4[@id='$sectionId']/following-sibling::table[1]//td[@class='name']/a")
    $credits = @()
    if ($section) {
        $section | ForEach-Object {
            if ($_) {
                $credits += $_.InnerText.Trim()
            }
        }
    }
    return $credits | Select-Object -Unique
}

# Extract Directed by from HTML
$director = Get-Credits -sectionId "director"
$director = $($director -join '; ')

# Extract Writing Credits from HTML
$writtenBy = @()
$writerNodes = $fullCasthtmlDocument.DocumentNode.SelectNodes("//h4[@id='writer']/following-sibling::table[1]//td[@class='name']/a")
if ($writerNodes) {
    $writerNodes | ForEach-Object {
        if ($_) {
            $writtenBy += $_.InnerText.Trim()
        }
    }
}
$writtenBy = $writtenBy | Select-Object -Unique
$writtenBy = $($writtenBy -join '; ')

# Extract Edited by from HTML
$editedBy = Get-Credits -sectionId "editor"
$editedBy = $($editedBy -join '; ')

# Extract Cast from HTML
   $actors = @()
   $castNodes = $fullCasthtmlDocument.DocumentNode.SelectNodes("//h4[@id='cast']/following-sibling::table[1]//tr[td[@class='primary_photo']]")
   if ($castNodes) {
       $castNodes | ForEach-Object {
           $actorNameNode = $_.SelectSingleNode(".//td[2]/a")
           $characterNode = $_.SelectSingleNode(".//td[@class='character']/a")
           if ($actorNameNode) {
               $actorName = $actorNameNode.InnerText.Trim()
               $characterName = if ($characterNode) { $characterNode.InnerText.Trim() } else { "Undefined" }
               $actors += @{ Name = $actorName; Character = $characterName }
           }
       }
   }
   
# Format Top 3 Casts
$topCasts = $actors | Select-Object -First 5
$topCasts = ($topCasts | ForEach-Object { $_.Name }) -join '; '

# Extract and Set other required fields from JSON
$isTvSeries = $jsonObject.props.pageProps.aboveTheFoldData.titleType.isSeries
$isTvEpisode = $jsonObject.props.pageProps.aboveTheFoldData.titleType.isEpisode
$seriesTitle = $jsonObject.props.pageProps.aboveTheFoldData.series.series.titleText.text
$seasonNumber = $jsonObject.props.pageProps.aboveTheFoldData.series.episodeNumber.seasonNumber
$episodeNumber = $jsonObject.props.pageProps.aboveTheFoldData.series.episodeNumber.episodeNumber
$title = $jsonObject.props.pageProps.aboveTheFoldData.titleText.text
$dateReleased = "{0:D4}-{1:D2}-{2:D2}" -f $jsonObject.props.pageProps.aboveTheFoldData.releaseDate.year, $jsonObject.props.pageProps.aboveTheFoldData.releaseDate.month, $jsonObject.props.pageProps.aboveTheFoldData.releaseDate.day
$genre = ($jsonObject.props.pageProps.aboveTheFoldData.genres.genres | ForEach-Object { $_.text }) -join "; "
$primaryImage = $jsonObject.props.pageProps.aboveTheFoldData.primaryImage.url
$comment = "IMDb ID: $imdb"
$keyWords = "$topCasts"
if ($isTvEpisode) { $title = $seriesTitle + " - " + $title}

# Check if It is TV Series ID or Not
 do {
	 
	if ($isTvSeries) {
		
		Write-Host "The IMDb ID you just inserted is a TV Series ID" -ForegroundColor Red
		Write-Host "For each Episode," -ForegroundColor Magenta
		Write-Host "you must insert the IMDb ID of that specific Episode." -ForegroundColor Magenta
		Write-Host "Insert (OK) to Continue" -ForegroundColor Yellow
		$confirmation = Read-Host "or Press (Enter) to Exit"
		$confirmation = $confirmation.ToUpper()
		
		if ($confirmation -eq "OK") {
			
			break
			
		} else {

			Write-Host "Closed" -ForegroundColor Magenta
			Exit

		}
		
	 } else {
		 
		 break
		 
	 }
	 
	} while ($true)

# Display collected information
Write-Host
Write-Host "Collected Information " -BackgroundColor DarkYellow -ForegroundColor White
Write-Host "----------------------" -BackgroundColor DarkYellow -ForegroundColor White
if ($isTvEpisode) { Write-Host "TV Series: $seriesTitle" }
if ($isTvEpisode) { Write-Host "Season Number: $seasonNumber" }
if ($isTvEpisode) { Write-Host "Episode Number: $episodeNumber" }
if ($isTvEpisode) { Write-Host "Episode Title: $title" } else { Write-Host "Movie Title: $title" }
Write-Host "Directors: $director"
Write-Host "Writers: $writtenBy"
Write-Host "Editors: $editedBy"
Write-Host "Genres: $genre"
Write-Host "Release Date: $dateReleased"
Write-Host "Comment: $comment"
Write-Host "IMDB ID: $imdb"
Write-Host "Encoder: $encodedBy"
Write-Host "Actors:"

foreach ($actor in $actors) {
	Write-Host " - " -ForegroundColor White -NoNewline
	Write-Host "$($actor.Name)" -NoNewline
	Write-Host " as " -ForegroundColor White -NoNewline
	Write-Host "$($actor.Character)"
}

# Runs the Cover Setter
if ($isCoverNeeded -eq $null) {
	
	$coverAttacherPath = Join-Path $PSScriptRoot "coverAttacher.ps1"
	. $coverAttacherPath -coverArtUrl $primaryImage -mkvFiles $mkvFiles -silentMode $true
	
}

# Call tagsElementCreator.ps1 to Create XML Shaped Data Tags
$tagsElementCreatorPath = Join-Path $PSScriptRoot "tagsElementCreator.ps1"
. $tagsElementCreatorPath

# Ask for confirmation
Write-Host "Is the above information correct?" -ForegroundColor DarkYellow
$confirmation = Read-Host "Press (Enter) if its Correct / Insert (E) to Edit / Insert (X) to Exit"

 do {
	 
    if ($confirmation -eq "") {
		
		mkvpropedit -q $mkvFiles --tags all:$tempTagsPath
		Write-Host "Changes saved" -ForegroundColor Green
		Start-Sleep -Seconds 1
		Exit
  
    } elseif ($confirmation -eq "E" -or $confirmation -eq "e") {
		
		if (!$rCoverPrompt) { Write-Warning "New cover, based on the IMDb ID you inserted, has been Attached to the file." }
		if (!$rCoverPrompt) { $rCoverPrompt = Read-Host "Do you want to keep it or remove it? Insert (K) to Keep, (R) to Remove and (X) to" }
		
		if ($rCoverPrompt -eq "K" -or $rCoverPrompt -eq "k") {
			
			$tagsEditorPath = Join-Path $PSScriptRoot "tagsEditor.ps1"
			. $tagsEditorPath -loaderOFF $true -mkvFiles $mkvFiles
			break
			
		} elseif ($rCoverPrompt -eq "R" -or $rCoverPrompt -eq "r") {
			
			$tagsRemoverPath = Join-Path $PSScriptRoot "tagsRemover.ps1"
			. $tagsRemoverPath -mkvFiles $mkvFiles -removerFlag "C" -silentMode $true
			$confirmation = "E"
			$rCoverPrompt = "K"
			
		} elseif ($rCoverPrompt -eq "X" -or $rCoverPrompt -eq "x") {
			
			$confirmation = "X"
			
		} else {
			
			Write-Host "Invalid input." -ForegroundColor Red
			$rCoverPrompt = Read-Host "Do you want to keep Cover Art or remove it? Insert (K) to Keep, (R) to Remove and (X) to"
			$confirmation = "E"
			
		}
	  
    } elseif ($confirmation -eq "X" -or $confirmation -eq "x") {
		
		if (!$rCoverPrompt) { Write-Warning "New cover, based on the IMDb ID you inserted, has been Attached to the file." }
		if ($rCoverPrompt -ne "K") { $rCoverPrompt = Read-Host "Do you want to keep Cover Art or remove it? Insert (K) to Keep and (R) to Remove" }
		
		if ($rCoverPrompt -eq "K" -or $rCoverPrompt -eq "k") {
			
			Exit
			
		} elseif ($rCoverPrompt -eq "R" -or $rCoverPrompt -eq "r") {
			
			$tagsRemoverPath = Join-Path $PSScriptRoot "tagsRemover.ps1"
			. $tagsRemoverPath -mkvFiles $mkvFiles -removerFlag "C" -silentMode $true
			$confirmation = "X"
			$rCoverPrompt = "K"
			
		} else {
			
			Write-Host "Invalid input." -ForegroundColor Red
			$confirmation = "X"
			
		}
	  
    } else {
		
		Write-Host "Invalid input." -ForegroundColor Red
		$confirmation = Read-Host "Press (Enter) if its Correct / Insert (E) to Edit"
	  
    }
	
  } while ($true)