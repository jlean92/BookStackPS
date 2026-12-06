$script:BookStackConnection = $null
# Load private functions
$PrivateFunctions = Get-ChildItem `
    -Path "$PSScriptRoot\Private" `
    -Filter "*.ps1" `
    -Recurse `
    -File

foreach ($Function in $PrivateFunctions) {
    . $Function.FullName
}

# Load public functions
$PublicFunctions = Get-ChildItem `
    -Path "$PSScriptRoot\Public" `
    -Filter "*.ps1" `
    -Recurse `
    -File

foreach ($Function in $PublicFunctions) {
    . $Function.FullName
}

# Export public functions
if ($PublicFunctions) {
    Export-ModuleMember -Function $PublicFunctions.BaseName
}