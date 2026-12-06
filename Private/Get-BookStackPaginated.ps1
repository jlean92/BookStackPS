function Get-BookStackPaginated {

    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Endpoint,

        [hashtable]$Query = @{},

        [ValidateRange(1, 500)]
        [int]$PageSize = 100
    )

    $Offset = 0

    $RequestQuery = $Query.Clone()

    do {

        $RequestQuery["count"]  = $PageSize
        $RequestQuery["offset"] = $Offset

        $Response = Invoke-BookStackApi `
            -Endpoint $Endpoint `
            -Query $RequestQuery

        $Items = @($Response.data)

        if ($Items.Count -eq 0) {
            break
        }

        foreach ($Item in $Items) {
            $Item
        }

        $Offset += $Items.Count

    } while ($Offset -lt $Response.total)
}