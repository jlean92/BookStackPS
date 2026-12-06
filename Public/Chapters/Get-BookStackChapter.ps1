function Get-BookStackChapter {

    [CmdletBinding(DefaultParameterSetName = "List")]
    param(
        [Parameter(Mandatory, ParameterSetName = "ById")]
        [ValidateRange(1, 2147483647)]
        [int]$Id,

        [Parameter(ParameterSetName = "List")]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(ParameterSetName = "List")]
        [ValidateRange(1, 2147483647)]
        [int]$BookId
    )

    if ($PSCmdlet.ParameterSetName -eq "ById") {

        Invoke-BookStackApi -Endpoint "chapters/$Id"
        return
    }

    $Query = @{
        sort = "+id"
    }

    if ($PSBoundParameters.ContainsKey("Name")) {
        $Query["filter[name]"] = $Name
    }

    if ($PSBoundParameters.ContainsKey("BookId")) {
        $Query["filter[book_id]"] = $BookId
    }

    Get-BookStackPaginated `
        -Endpoint "chapters" `
        -Query $Query
}