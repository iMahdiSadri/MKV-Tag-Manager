# Get the Cover Art URL
param (

  [string]$mkvFiles,
  [string]$coverArtUrl,
  [bool]$silentMode
  
)

# Body of Setter Function
function Set-Cover ($Extention, $mime) {

# Setting Files Names and Addresses
Write-Host "Setting Cover Art..." -ForegroundColor Blue
$inputFile = "$env:USERPROFILE\AppData\Roaming\Mahdi Sadri\MKV Tag Manager\downloadedCover.$Extention"
$outputFile = "$env:USERPROFILE\AppData\Roaming\Mahdi Sadri\MKV Tag Manager\cover.$Extention"

# Download Cover File
Invoke-WebRequest -Uri $coverArtUrl -OutFile $inputFile

# Load .NET assembly for System.Drawing
Add-Type -AssemblyName System.Drawing

# Function to resize an image maintaining aspect ratio
function Resize-Image {
  param(
    [Parameter(Mandatory=$true)]
    [string] $InputPath,
    [Parameter(Mandatory=$true)]
    [string] $OutputPath,
    [int] $MinWidth = 600
  )

  # Get image dimensions
  try {
    $image = [System.Drawing.Image]::FromFile($InputPath)
    $width = $image.Width
    $height = $image.Height
    Write-Host "Loaded image (Width: $width, Height: $height)" -ForegroundColor DarkCyan
  } catch {
    Write-Error "Error loading image: $InputPath"
    return
  }

  # Calculate new dimensions based on MinWidth
  $newWidth = $MinWidth
  $newHeight = ($MinWidth * $height) / $width

  if ($newHeight -lt $MinWidth) {
    $newHeight = $MinWidth
    $newWidth = ($MinWidth * $width) / $height
  }

  # Ensure valid dimensions
  if ($newWidth -le 0 -or $newHeight -le 0) {
    Write-Error "Invalid dimensions. Width and height must be positive values. Provided dimensions: Width=$newWidth, Height=$newHeight"
    return
  }

  Write-Host "Calculated new dimensions (Width: $newWidth, Height: $newHeight)" -ForegroundColor DarkCyan

  # Create a new bitmap with the resized dimensions
  try {
    $resizedImage = New-Object System.Drawing.Bitmap([int]$newWidth, [int]$newHeight)
  } catch {
    Write-Error "Error creating resized image."
    return
  }

  # Graphics object and InterpolationMode (optional)
  $graphics = [System.Drawing.Graphics]::FromImage($resizedImage)

  if ($graphics) {
    Write-Host "Graphics object created successfully." -ForegroundColor Green
    try {
      $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    } catch {
      Write-Warning "InterpolationMode not available. Using default settings."
    }
  } else {
    Write-Error "Error creating Graphics object from resized image."
  }

  # Draw the original image onto the resized bitmap
  if ($graphics) {
    try {
      $graphics.DrawImage($image, 0, 0, $newWidth, $newHeight)
    } catch {
      Write-Error "Error drawing image onto resized bitmap."
    }
  }

  # Save the resized image
  if ($graphics) {
    try {
      $resizedImage.Save($OutputPath)
    } catch {
      Write-Error "Error saving resized image to: $OutputPath"
    } finally {
      $graphics.Dispose()
    }
  }

  # Clean up resources (even if errors occurred)
  $image.Dispose()
}


# Usage
Resize-Image -InputPath $inputFile -OutputPath $outputFile


# Removing possible Cover Arts
$tagsRemoverPath = Join-Path $PSScriptRoot "tagsRemover.ps1"
. $tagsRemoverPath -mkvFiles $mkvFiles -removerFlag "C" -silentMode $true

# Adding to MKV Attachments
mkvpropedit -q $mkvFiles --attachment-name "cover.$Extention" --attachment-description "Cover" --attachment-mime-type $mime --add-attachment $outputFile

}

function IsValidUrl {
    param (
        [string]$url
    )
    try {
        $uri = [System.Uri]::new($url)
        return $true
    } catch {
        return $false
    }
}

if (!$silentMode) { $coverArtUrl = Read-Host "Insert URL of Cover Art" }

# Check if Cover Art URL is valued and responsive
Write-Host "Checking Cover Art..." -ForegroundColor Blue
if (-not [string]::IsNullOrWhiteSpace($coverArtUrl) -and (IsValidUrl -url $coverArtUrl)) {
	
    $response = Invoke-WebRequest -Uri $coverArtUrl -Method Head -ErrorAction Stop
	
    if ($response.StatusCode -eq 200) {
		
		if ($response.Headers["Content-Type"] -eq "image/jpeg") {
			
			Set-Cover "jpg" "image/jpeg"
			
		} elseif ($response.Headers["Content-Type"] -eq "image/png") {
			
			Set-Cover "png" "image/png"
			
		} else {
			
			Write-Warning "The Cover is not Compatible."
			Start-Sleep -Seconds 1
			
		}
		
	} else {
		
		Write-Warning "No response received or Cover Art URL is empty."
		Write-Output "Status Code: $($response.StatusCode)"
		Start-Sleep -Seconds 2
		
	}
	
} else {
	
    Write-Warning "Invalid or empty Cover Art URL. No request made."
	Start-Sleep -Seconds 1

}