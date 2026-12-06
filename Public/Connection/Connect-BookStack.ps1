function Connect-BookStack {

    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Url,

        [PSCredential]$Credential
    )

    $Url = $Url.TrimEnd("/")

    $ParsedUri = $null

    if (-not [Uri]::TryCreate(
        $Url,
        [UriKind]::Absolute,
        [ref]$ParsedUri
    )) {
        throw "La URL proporcionada no es válida."
    }

    if ($ParsedUri.Scheme -ne "https") {
        throw "La conexión debe utilizar HTTPS."
    }

    if (-not $Credential) {

        $Credential = Get-Credential `
            -Message "Token ID como usuario y Token Secret como contraseña"
    }

    if (-not $Credential) {
        throw "No se han proporcionado credenciales."
    }

    $PreviousConnection = $script:BookStackConnection

    $script:BookStackConnection = [PSCustomObject]@{
        Url         = $Url
        Credential  = $Credential
        ConnectedAt = Get-Date
    }

    try {

        $null = Invoke-BookStackApi `
            -Endpoint "books" `
            -Query @{ count = 1 }

        Get-BookStackConnection

    }
    catch {

        $script:BookStackConnection = $PreviousConnection

        throw
    }
}