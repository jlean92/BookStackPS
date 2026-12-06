function New-BookStackBook {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [string]$Description
    )

    $Body = @{
        name = $Name
    }

    if ($PSBoundParameters.ContainsKey("Description")) {
        $Body["description"] = $Description
    }

    if ($PSCmdlet.ShouldProcess($Name, "Crear libro")) {

        Invoke-BookStackApi `
            -Endpoint "books" `
            -Method POST `
            -Body $Body
    }
}