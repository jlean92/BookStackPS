<#
.SYNOPSIS
    Consulta los libros disponibles.

.DESCRIPTION
    Consulta los libros disponibles.
    Utiliza la API REST de BookStack.

.PARAMETER Id
    Identificador numerico del recurso.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER ShelfId
    Identificador de la estanteria.

.EXAMPLE
    Get-BookStackBook -Name "Servidores"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.0
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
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