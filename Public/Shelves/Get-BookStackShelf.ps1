function Get-BookStackShelf {

    [CmdletBinding(DefaultParameterSetName = "All")]
    param(
        [Parameter(Mandatory, ParameterSetName = "ById")]
        [ValidateRange(1, 2147483647)]
        [int]$Id,

        [Parameter(Mandatory, ParameterSetName = "ByName")]
        [ValidateNotNullOrEmpty()]
        [string]$Name
    )

    switch ($PSCmdlet.ParameterSetName) {

        "ById" {
            Invoke-BookStackApi -Endpoint "shelves/$Id"
        }

        "ByName" {
            Get-BookStackPaginated `
                -Endpoint "shelves" `
                -Query @{
                    "filter[name]" = $Name
                    sort = "+id"
                }
        }

        "All" {
            Get-BookStackPaginated `
                -Endpoint "shelves" `
                -Query @{ sort = "+id" }
        }
    }
}