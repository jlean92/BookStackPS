<#
.SYNOPSIS
    Modifica un libro existente.

.DESCRIPTION
    Modifica un libro existente.
    Utiliza la API REST de BookStack.

.PARAMETER Id
    Identificador numerico del recurso.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER Description
    Descripcion del recurso.

.EXAMPLE
    Set-BookStackBook -Id 1 -Description "Documentacion tecnica"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Set-BookStackBook {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateRange(1, 2147483647)]
        [int]$Id,

        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [AllowEmptyString()]
        [string]$Description
    )

    process {

        $Body = @{}

        if ($PSBoundParameters.ContainsKey("Name")) {
            $Body["name"] = $Name
        }

        if ($PSBoundParameters.ContainsKey("Description")) {
            $Body["description"] = $Description
        }

        if ($Body.Count -eq 0) {
            throw "Debes indicar al menos un campo para modificar."
        }

        if ($PSCmdlet.ShouldProcess($Id, "Modificar libro")) {

            Invoke-BookStackApi `
                -Endpoint "books/$Id" `
                -Method PUT `
                -Body $Body
        }
    }
}