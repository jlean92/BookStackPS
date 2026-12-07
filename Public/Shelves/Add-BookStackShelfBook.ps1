<#
.SYNOPSIS
    Asocia libros a una estanteria.

.DESCRIPTION
    Agrega libros conservando las asociaciones existentes y evitando duplicados.

.PARAMETER ShelfId
    Identificador de la estanteria.

.PARAMETER BookIds
    Identificadores de los libros.

.EXAMPLE
    Add-BookStackShelfBook -ShelfId 1 -BookIds 2,3

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Add-BookStackShelfBook {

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
        ($CurrentIds + $BookIds) |
            Select-Object -Unique
    )

    if ($NewIds.Count -eq $CurrentIds.Count) {
        Write-Verbose "Los libros ya estan asociados."
        return $Shelf
    }

    if ($PSCmdlet.ShouldProcess(
        $ShelfId,
        "Asociar libros a estanteria"
    )) {

        Set-BookStackShelf `
            -Id $ShelfId `
            -BookIds $NewIds `
            -Confirm:$false
    }
}