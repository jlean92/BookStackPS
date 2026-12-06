function Get-BookStackBook {

    [CmdletBinding(DefaultParameterSetName = "All")]
    param(
        [Parameter(Mandatory, ParameterSetName = "ById")]
        [ValidateRange(1, 2147483647)]
        [int]$Id,

        [Parameter(Mandatory, ParameterSetName = "ByName")]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(Mandatory, ParameterSetName = "ByShelf")]
        [ValidateRange(1, 2147483647)]
        [int]$ShelfId
    )

    switch ($PSCmdlet.ParameterSetName) {

        "ById" {
            Invoke-BookStackApi -Endpoint "books/$Id"
        }

        "ByName" {
            Get-BookStackPaginated `
                -Endpoint "books" `
                -Query @{
                    "filter[name]" = $Name
                    sort = "+id"
                }
        }

        "ByShelf" {
            $Shelf = Get-BookStackShelf -Id $ShelfId
            $Shelf.books
        }

        "All" {
            Get-BookStackPaginated `
                -Endpoint "books" `
                -Query @{ sort = "+id" }
        }
    }
}