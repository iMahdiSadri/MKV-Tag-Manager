# Function to create XML element
function Create-XmlElement {
    param (
        [System.Xml.XmlDocument]$xmlDoc,
        [string]$Name,
        [string]$Value
    )
    $element = $xmlDoc.CreateElement($Name)
    $element.InnerText = $Value
    return $element
}

# Create XML document
$xmlDoc = New-Object System.Xml.XmlDocument
$xmlDecl = $xmlDoc.CreateXmlDeclaration("1.0", "UTF-8", $null)
$xmlDoc.AppendChild($xmlDecl) | Out-Null

# Create root element
$tagsElement = $xmlDoc.CreateElement("Tags")
$xmlDoc.AppendChild($tagsElement) | Out-Null

# Function to add a tag to the XML
function Add-Tag {
    param (
        [System.Xml.XmlDocument]$xmlDoc,
        [System.Xml.XmlElement]$parent,
        [string]$targetTypeValue,
        [array]$elements
    )
    $tagElement = $xmlDoc.CreateElement("Tag")
    $parent.AppendChild($tagElement) | Out-Null

    $targetsElement = $xmlDoc.CreateElement("Targets")
    $tagElement.AppendChild($targetsElement) | Out-Null

    $targetTypeElement = Create-XmlElement $xmlDoc "TargetTypeValue" $targetTypeValue
    $targetsElement.AppendChild($targetTypeElement) | Out-Null

    foreach ($element in $elements) {
        $simpleElement = $xmlDoc.CreateElement("Simple")
        $tagElement.AppendChild($simpleElement) | Out-Null

        $nameElement = Create-XmlElement $xmlDoc "Name" $element.Name
        $simpleElement.AppendChild($nameElement) | Out-Null

        $stringElement = Create-XmlElement $xmlDoc "String" $element.String
        $simpleElement.AppendChild($stringElement) | Out-Null

        $languageElement = Create-XmlElement $xmlDoc "TagLanguageIETF" "und"
        $simpleElement.AppendChild($languageElement) | Out-Null

        if ($element.Character) {
            $characterElement = $xmlDoc.CreateElement("Simple")
            $simpleElement.AppendChild($characterElement) | Out-Null

            $characterNameElement = Create-XmlElement $xmlDoc "Name" "CHARACTER"
            $characterElement.AppendChild($characterNameElement) | Out-Null

            $characterStringElement = Create-XmlElement $xmlDoc "String" $element.Character
            $characterElement.AppendChild($characterStringElement) | Out-Null
        }
    }
}

# Create XML structure based on user selection
if ($isTvEpisode) {
    # TV Series
    Add-Tag $xmlDoc $tagsElement "70" @(@{ Name = "TITLE"; String = $seriesTitle })
    Add-Tag $xmlDoc $tagsElement "60" @(@{ Name = "PART_NUMBER"; String = $seasonNumber })
    $additionalElements = @(@{ Name = "PART_NUMBER"; String = $episodeNumber })
} else {
    # Movie
    $additionalElements = @()
}

$commonElements = @(
    @{ Name = "DATE_RELEASED"; String = $dateReleased },
    @{ Name = "TITLE"; String = $title },
    @{ Name = "GENRE"; String = $genre },
    @{ Name = "DIRECTOR"; String = $director },
    @{ Name = "WRITTEN_BY"; String = $writtenBy },
    @{ Name = "EDITED_BY"; String = $editedBy },
    @{ Name = "COMMENT"; String = $comment },
    @{ Name = "IMDB"; String = $imdb },
    @{ Name = "TMDB"; String = $tmdb },
    @{ Name = "ENCODED_BY"; String = $encodedBy },
	@{ Name = "KEYWORDS"; String = $keyWords },
    @{ Name = "RATING"; String = $rating }
)

foreach ($actor in $actors) {
    $commonElements += @{ Name = "ACTOR"; String = $actor.Name; Character = $actor.Character }
}

$allElements = $additionalElements + $commonElements
Add-Tag $xmlDoc $tagsElement "50" $allElements

# Save the XML document in the same directory as the .ps1 script
$tempTagsPath = "$env:USERPROFILE\AppData\Roaming\Mahdi Sadri\MKV Tag Manager\tempTags.xml"
$xmlDoc.Save($tempTagsPath)