<#
.SYNOPSIS
    Modifica o traslada un capitulo.

.DESCRIPTION
    Modifica o traslada un capitulo.
    Utiliza la API REST de BookStack.

.PARAMETER Id
    Identificador numerico del recurso.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER Description
    Descripcion del recurso.

.PARAMETER BookId
    Identificador del libro.

.PARAMETER Priority
    Prioridad de ordenacion del recurso.

.EXAMPLE
    Set-BookStackChapter -Id 1 -Priority 2

.NOTES
    Modulo: BookStackPS
    Version: 1.0.0
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Set-BookStackChapter {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateRange(1, 2147483647)]
        [int]$Id,

        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [AllowEmptyString()]
        [string]$Description,

        [ValidateRange(1, 2147483647)]
        [int]$BookId,

        [int]$Priority
    )

    process {

        $Body = @{}

        if ($PSBoundParameters.ContainsKey("Name")) {
            $Body["name"] = $Name
        }

        if ($PSBoundParameters.ContainsKey("Description")) {
            $Body["description"] = $Description
        }

        if ($PSBoundParameters.ContainsKey("BookId")) {
            $Body["book_id"] = $BookId
        }

        if ($PSBoundParameters.ContainsKey("Priority")) {
            $Body["priority"] = $Priority
        }

        if ($Body.Count -eq 0) {
            throw "Debes indicar al menos un campo para modificar."
        }

        if ($PSCmdlet.ShouldProcess($Id, "Modificar capitulo")) {

            Invoke-BookStackApi `
                -Endpoint "chapters/$Id" `
                -Method PUT `
                -Body $Body
        }
    }
}