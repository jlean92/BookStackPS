<#
.SYNOPSIS
    Cierra la conexion activa y libera las credenciales.

.DESCRIPTION
    Elimina el estado de conexion local. No revoca el token API en BookStack.

.EXAMPLE
    Disconnect-BookStack

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Disconnect-BookStack {

    [CmdletBinding()]
    param()

    $script:BookStackConnection = $null

    Write-Verbose "Conexión de BookStack eliminada."
}