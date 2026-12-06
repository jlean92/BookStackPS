function New-BookStackShelf {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [string]$Description,

        [int[]]$BookIds
    )

    $Body = @{
        name = $Name
    }

    if ($PSBoundParameters.ContainsKey("Description")) {
        $Body["description"] = $Description
    }

    if ($PSBoundParameters.ContainsKey("BookIds")) {
        $Body["books"] = @($BookIds)
    }

    if ($PSCmdlet.ShouldProcess($Name, "Crear estanteria")) {

        Invoke-BookStackApi `
            -Endpoint "shelves" `
            -Method POST `
            -Body $Body
    }
}
