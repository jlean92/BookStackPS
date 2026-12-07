<#
.SYNOPSIS
    Consulta el estado de la conexion activa.

.DESCRIPTION
    Devuelve el estado, URL y fecha de conexion sin exponer las credenciales.

.EXAMPLE
    Get-BookStackConnection

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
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