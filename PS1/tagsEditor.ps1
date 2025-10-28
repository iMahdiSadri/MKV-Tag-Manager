param (

	$mkvFiles,
	[bool]$loaderOFF

)

# Set Console to UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Call tagsElementLoader.ps1 and pass $mkvFiles
if (!$loaderOFF) {
$tagsElementLoaderPath = Join-Path $PSScriptRoot "tagsElementLoader.ps1"
. $tagsElementLoaderPath -mkvFiles $mkvFiles
}

# Write Notice for Usage
$emptyLine = [char]0x2551 + " " * 73 + [char]0x2551
$line1 = [char]0x2551 + " (NOTICE)" + " " * 64 + [char]0x2551
$line2 = [char]0x2551 + " - The current value is displayed next to the property name like this:" + " " * 3 + [char]0x2551
$line3 = [char]0x2551 + "                    Property Name [Current Value]" + " " * 24 + [char]0x2551
$line4 = [char]0x2551 + " - If you leave any field empty, the [Current Value] will not change." + " " * 4 + [char]0x2551
$line5 = [char]0x2551 + " - If you want to fill some properties with Multiple items," + " " * 14 + [char]0x2551
$line6 = [char]0x2551 + "   separate them with semi-colon (;) like this:" + " " * 26 + [char]0x2551
$line7 = [char]0x2551 + "                   Directors: Ethan Coen; Joel Coen" + " " * 22 + [char]0x2551
$line8 = [char]0x2551 + " - After filling each field, Press (Enter) to submit it." + " " * 17 + [char]0x2551

Write-Host
Write-Host $emptyLine -ForegroundColor Red -BackgroundColor Yellow
Write-Host $line1 -ForegroundColor Red -BackgroundColor Yellow
Write-Host $emptyLine -ForegroundColor Red -BackgroundColor Yellow
Write-Host $line2 -ForegroundColor Red -BackgroundColor Yellow
Write-Host $line3 -ForegroundColor Blue -BackgroundColor Yellow
Write-Host $emptyLine -ForegroundColor Red -BackgroundColor Yellow
Write-Host $line4 -ForegroundColor Red -BackgroundColor Yellow
Write-Host $emptyLine -ForegroundColor Red -BackgroundColor Yellow
Write-Host $line5 -ForegroundColor Red -BackgroundColor Yellow
Write-Host $line6 -ForegroundColor Red -BackgroundColor Yellow
Write-Host $line7 -ForegroundColor Blue -BackgroundColor Yellow
Write-Host $emptyLine -ForegroundColor Red -BackgroundColor Yellow
Write-Host $line8 -ForegroundColor Red -BackgroundColor Yellow
Write-Host $emptyLine -ForegroundColor Red -BackgroundColor Yellow

# Function to prompt for input and retain existing value if input is blank
function PromptForInput {
  param (
    [string]$prompt,
    [string]$defaultValue
  )

  $input = Read-Host $prompt
  if ($input -eq "") {
    return $defaultValue
  } else {
    return $input
  }
}

# Prompt for media type (Movie or TV Series)
Write-Host
if ($isTvEpisode -eq $null) {
$isTvEpisode = Read-Host "Is this an Episode of a TV Series? { Write (y) if it is, otherwise just press (Enter) }"
}

# Prompt for each variable
$seriesTitle = if ($isTvEpisode) { PromptForInput "TV Series Name [$seriesTitle]" $seriesTitle } else { "" }
$seasonNumber = if ($isTvEpisode) { PromptForInput "Season Number [$seasonNumber]" $seasonNumber } else { "" }
$episodeNumber = if ($isTvEpisode) { PromptForInput "Episode Number [$episodeNumber]" $episodeNumber } else { "" }
if ($isTvEpisode) { $titleCaption = "Episode Title [$title]" } else { $titleCaption = "Movie Title [$title]" }
$title = PromptForInput $titleCaption $title
$director = PromptForInput "Directors [$director]" $director
$writtenBy = PromptForInput "Writers [$writtenBy]" $writtenBy
$editedBy = PromptForInput "Editors [$editedBy]" $editedBy
$genre = PromptForInput "Genres [$genre]" $genre
$dateReleased = PromptForInput "Release Date {Year-Month-Day like = 1964-02-01} [$dateReleased]" $dateReleased
$comment = PromptForInput "Write a Comment [$comment]" $comment
$imdb = PromptForInput "IMDB ID {Like = tt0095765} [$imdb]" $imdb
$tmdb = PromptForInput "TMDB {Start with tv/ or movie/, like = tv/13916} [$tmdb]" $tmdb
$encodedBy = PromptForInput "Encoder [$encodedBy]" $encodedBy
$keyWords = PromptForInput "Tags [$keyWords]" $keyWords
$rating = PromptForInput "Rate this movie or episode {between 0 and 5 with decimal values possible, like = 2.7} [$rating]" $rating

# Actors List Action Prompt
Write-Host "Do you want to Keep current Actors list and Add new values to it," -ForegroundColor DarkYellow
Write-Host "or just Remove and Creat a new one?" -ForegroundColor DarkYellow
$actorsListPromp = Read-Host "Press (Enter) to Keep it / Insert (R) to Remove"
 do {
	 
    if ($actorsListPromp -eq "R" -or $actorsListPromp -eq "r") {
		
		$actorName = ""
		$characterName = ""
		$actors = @{ Name = $actorName; Character = $characterName }
		break
	  
    } elseif ($actorsListPromp -eq "") {
		
		break
	  
    } else {
			
		Write-Host "Invalid input." -ForegroundColor Red
		$actorsListPromp = Read-Host "Press (Enter) to Keep it / Insert (R) to Remove"
	  
    }
	
  } while ($true)

# Prompt for actors until the user chooses to stop
do {
  $actorName = Read-Host "Insert Actor's Name or just press (Enter) to finish"
  if ($actorName -ne "") {
    $characterName = Read-Host "Character's Name of that Actor"
    $actors += @{ Name = $actorName; Character = $characterName }
  }
} while ($actorName -ne "")

# Display collected information
Write-Host
Write-Host "Collected Information " -BackgroundColor Cyan -ForegroundColor Black
Write-Host "----------------------" -BackgroundColor Cyan -ForegroundColor Black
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
Write-Host "TMDB: $tmdb"
Write-Host "Encoder: $encodedBy"
Write-Host "Rating: $rating"
Write-Host "Actors:"

foreach ($actor in $actors) {
	Write-Host " - " -ForegroundColor White -NoNewline
	Write-Host "$($actor.Name)" -NoNewline
	Write-Host " as " -ForegroundColor White -NoNewline
	Write-Host "$($actor.Character)"
}

# Call tagsElementCreator.ps1
$tagsElementCreatorPath = Join-Path $PSScriptRoot "tagsElementCreator.ps1"
. $tagsElementCreatorPath

# Ask for confirmation
Write-Host "Is the above information correct?" -ForegroundColor DarkYellow
$confirmation = Read-Host "Press (Enter) if its Correct / Insert (X) to Exit"

 do {
	 
    if ($confirmation -eq "X" -or $confirmation -eq "x") {
		
		Write-Host "Changes not saved" -ForegroundColor Magenta
		Start-Sleep -Seconds 1
		Exit
	  
    } elseif ($confirmation -eq "") {
		
		mkvpropedit -q $mkvFiles --tags all:$tempTagsPath
		Write-Host "Changes saved" -ForegroundColor Green
		Start-Sleep -Seconds 1
		Exit
	  
    } else {
			
		Write-Host "Invalid input." -ForegroundColor Red
		$confirmation = Read-Host "Press (Enter) if its Correct / Insert (X) to Exit"
	  
    }
	
  } while ($true)
 