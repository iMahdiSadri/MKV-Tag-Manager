param (

	$mkvFiles

)

# Extract XML data using mkvextract and load it into an XML object
[xml]$tempXml = & mkvextract $mkvFiles tags

# Initialize variables
$seriesTitle = ""
$seasonNumber = ""
$episodeNumber = ""
$dateReleased = ""
$title = ""
$genre = ""
$director = ""
$writtenBy = ""
$editedBy = ""
$comment = ""
$imdb = ""
$tmdb = ""
$encodedBy = ""
$keyWords = ""
$rating = ""
$actors = @()

# Parse the XML
foreach ($tag in $tempXml.Tags.Tag) {
    foreach ($simple in $tag.Simple) {
        switch ($simple.Name) {
            "TITLE" { 
                if ($tag.Targets.TargetTypeValue -eq 70) {
                    $seriesTitle = $simple.String
                } else {
                    $title = $simple.String
                }
            }
            "PART_NUMBER" {
                if ($tag.Targets.TargetTypeValue -eq 60) {
                    $seasonNumber = $simple.String
                } elseif (-not $tag.Targets.HasChildNodes) {
                    $episodeNumber = $simple.String
                } elseif ($tag.Targets.TargetTypeValue -eq 50) {
                    $episodeNumber = $simple.String
                } elseif ($tag.Targets.TargetType -eq "MOVIE") {
                    $episodeNumber = $simple.String
                } elseif ($tag.Targets.TargetType -eq "EPISODE") {
                    $episodeNumber = $simple.String
                }
            }
            "DATE_RELEASED" { $dateReleased = $simple.String }
            "GENRE" { $genre = $simple.String }
            "DIRECTOR" { $director = $simple.String }
            "WRITTEN_BY" { $writtenBy = $simple.String }
            "EDITED_BY" { $editedBy = $simple.String }
            "COMMENT" { $comment = $simple.String }
            "IMDB" { $imdb = $simple.String }
            "TMDB" { $tmdb = $simple.String }
            "ENCODED_BY" { $encodedBy = $simple.String }
			"KEYWORDS" { $keyWords = $simple.String }
            "RATING" { $rating = $simple.String }
            "ACTOR" {
                $actor = @{
                    Name = $simple.String
                    Character = ($simple.Simple | Where-Object { $_.Name -eq "CHARACTER" }).String
                }
                $actors += $actor
            }
        }
    }
}

# Ensure that the XML parsing handles all edge cases and invalid XML structures
if (-not $tempXml.Tags.Tag) {
    Write-Error "No tags found in the XML."
}