<#
.SYNOPSIS
    Consulta las estanterias disponibles.

.DESCRIPTION
    Consulta las estanterias disponibles.
    Utiliza la API REST de BookStack.

.PARAMETER Id
    Identificador numerico del recurso.

.PARAMETER Name
    Nombre del recurso.

.EXAMPLE
    Get-BookStackShelf -Id 1

.NOTES
    Modulo: BookStackPS
    Version: 1.0.0
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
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