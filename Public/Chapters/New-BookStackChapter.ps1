<#
.SYNOPSIS
    Crea un nuevo capitulo.

.DESCRIPTION
    Crea un nuevo capitulo.
    Utiliza la API REST de BookStack.

.PARAMETER BookId
    Identificador del libro.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER Description
    Descripcion del recurso.

.PARAMETER Priority
    Prioridad de ordenacion del recurso.

.EXAMPLE
    New-BookStackChapter -BookId 1 -Name "Linux"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.0
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function New-BookStackChapter {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateRange(1, 2147483647)]
        [int]$BookId,

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [string]$Description,

        [int]$Priority
    )

    $Body = @{
        book_id = $BookId
        name    = $Name
    }

    if ($PSBoundParameters.ContainsKey("Description")) {
        $Body["description"] = $Description
    }

    if ($PSBoundParameters.ContainsKey("Priority")) {
        $Body["priority"] = $Priority
    }

    if ($PSCmdlet.ShouldProcess(
        "$Name (Book ID: $BookId)",
        "Crear capitulo"
    )) {

        Invoke-BookStackApi `
            -Endpoint "chapters" `
            -Method POST `
            -Body $Body
    }
}