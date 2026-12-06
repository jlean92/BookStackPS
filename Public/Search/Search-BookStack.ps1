function Search-BookStack {

    [CmdletBinding(DefaultParameterSetName = "Global")]
    param(
        [Parameter(Mandatory, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$Query,

        [Parameter(ParameterSetName = "ByBook")]
        [ValidateRange(1, 2147483647)]
        [int]$BookId,

        [Parameter(ParameterSetName = "ByChapter")]
        [ValidateRange(1, 2147483647)]
        [int]$ChapterId,

        [ValidateRange(1, 100)]
        [int]$Count = 20,

        [ValidateRange(1, 2147483647)]
        [int]$Page = 1
    )

    $Endpoint = switch ($PSCmdlet.ParameterSetName) {

        "ByBook" {
            "search/book/$BookId"
        }

        "ByChapter" {
            "search/chapter/$ChapterId"
        }

        default {
            "search"
        }
    }

    $Response = Invoke-BookStackApi `
        -Endpoint $Endpoint `
        -Query @{
            query = $Query
            count = $Count
            page  = $Page
        }

    $Response
}