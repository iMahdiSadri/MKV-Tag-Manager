param (

	$mkvFiles

)

# Call tagsElementLoader.ps1 and pass $mkvFiles
$tagsElementLoaderPath = Join-Path $PSScriptRoot "tagsElementLoader.ps1"
. $tagsElementLoaderPath -mkvFiles $mkvFiles

# Function to prompt for input, validate numerical range (0-5 with two decimals), and retain existing value if input is blank
function PromptForValidRating {
  param (
    [string]$prompt,
    [string]$defaultValue
  )

  do {
    $input = Read-Host $prompt
    if ($input -eq "") {
      # Return default value if input is blank
      return $defaultValue
    }

    # Validate numerical input between 0 and 5 (inclusive) with up to two decimals using a regular expression
    if ([regex]::IsMatch($input, '^(?:[0-4]\.[0-9]{1,2}|[0-5])$')) {
      return $input
    } else {
      Write-Warning "Invalid rating. Please enter a number between 0 and 5, allowing up to two decimal places (e.g., 2.78, 4.0)."
	  if (-not [double]::TryParse($input, [ref]$null)) {
		  Write-Warning "The input is not a number."
	  }
    }
  } while ($true)
}

# Prompt for rating using the improved function
$rating = PromptForValidRating "Rate this movie or episode (between 0 and 5 with up to two decimals, like = 2.78) [$rating]"

# Call tagsElementCreator.ps1
$tagsElementCreatorPath = Join-Path $PSScriptRoot "tagsElementCreator.ps1"
. $tagsElementCreatorPath

# Set Tags Again
mkvpropedit -q $mkvFiles --tags all:$tempTagsPath

Write-Host "Rating saved" -ForegroundColor Green
Start-Sleep -Seconds 1