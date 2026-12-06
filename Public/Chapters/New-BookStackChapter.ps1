function New-BookStackChapter {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateRange(1, 2147483647)]
        [int]$BookId,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [string]$Description,

        [int]$Priority
    )

    $Body = @{
        book_id = $BookId
        name    = $Name
    }

    if ($PSBoundParameters.ContainsKey("Description")) {
        $Body["description"] = $Description
    }

    if ($PSBoundParameters.ContainsKey("Priority")) {
        $Body["priority"] = $Priority
    }

    if ($PSCmdlet.ShouldProcess(
        "$Name (Book ID: $BookId)",
        "Crear capitulo"
    )) {

        Invoke-BookStackApi `
            -Endpoint "chapters" `
            -Method POST `
            -Body $Body
    }
}