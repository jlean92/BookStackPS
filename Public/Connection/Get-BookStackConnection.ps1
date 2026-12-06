function Get-BookStackConnection {

    [CmdletBinding()]
    param()

    if ($null -eq $script:BookStackConnection) {

        return [PSCustomObject]@{
            Connected   = $false
            Url         = $null
            ConnectedAt = $null
        }
    }

    [PSCustomObject]@{
        Connected   = $true
        Url         = $script:BookStackConnection.Url
        ConnectedAt = $script:BookStackConnection.ConnectedAt
    }
}