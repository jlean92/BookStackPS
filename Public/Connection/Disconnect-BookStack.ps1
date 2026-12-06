function Disconnect-BookStack {

    [CmdletBinding()]
    param()

    $script:BookStackConnection = $null

    Write-Verbose "Conexión de BookStack eliminada."
}