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