<#
.SYNOPSIS
    Desasocia libros de una estanteria.

.DESCRIPTION
    Elimina asociaciones sin eliminar los libros de BookStack.

.PARAMETER ShelfId
    Identificador de la estanteria.

.PARAMETER BookIds
    Identificadores de los libros.

.EXAMPLE
    Remove-BookStackShelfBook -ShelfId 1 -BookIds 2

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Remove-BookStackShelfBook {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateRange(1, 2147483647)]
        [int]$ShelfId,

        [Parameter(Mandatory)]
        [ValidateRange(1, 2147483647)]
        [int[]]$BookIds
    )

    $Shelf = Get-BookStackShelf -Id $ShelfId

    $CurrentIds = @(
        $Shelf.books | ForEach-Object { [int]$_.id }
    )

    $NewIds = @(
        $CurrentIds | Where-Object {
            $_ -notin $BookIds
        }
    )

    if ($NewIds.Count -eq $CurrentIds.Count) {
        Write-Verbose "Los libros no estaban asociados."
        return $Shelf
    }

    if ($PSCmdlet.ShouldProcess(
        $ShelfId,
        "Desvincular libros de estanteria"
    )) {

        Set-BookStackShelf `
            -Id $ShelfId `
            -BookIds $NewIds `
            -Confirm:$false
    }
}