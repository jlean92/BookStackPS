<#
.SYNOPSIS
    Modifica una estanteria existente.

.DESCRIPTION
    Modifica los campos proporcionados. BookIds sustituye la lista completa de libros asociados.

.PARAMETER Id
    Identificador numerico del recurso.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER Description
    Descripcion del recurso.

.PARAMETER BookIds
    Identificadores de los libros.

.EXAMPLE
    Set-BookStackShelf -Id 1 -Name "Infraestructura TI"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Set-BookStackShelf {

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

        [AllowEmptyCollection()]
        [int[]]$BookIds
    )

    process {

        $Body = @{}

        if ($PSBoundParameters.ContainsKey("Name")) {
            $Body["name"] = $Name
        }

        if ($PSBoundParameters.ContainsKey("Description")) {
            $Body["description"] = $Description
        }

        if ($PSBoundParameters.ContainsKey("BookIds")) {
            $Body["books"] = @($BookIds)
        }

        if ($Body.Count -eq 0) {
            throw "Debes indicar al menos un campo para modificar."
        }

        if ($PSCmdlet.ShouldProcess($Id, "Modificar estanteria")) {

            Invoke-BookStackApi `
                -Endpoint "shelves/$Id" `
                -Method PUT `
                -Body $Body
        }
    }
}