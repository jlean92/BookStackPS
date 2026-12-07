<#
.SYNOPSIS
    Elimina una estanteria.

.DESCRIPTION
    Elimina una estanteria.
    Utiliza la API REST de BookStack.

.PARAMETER Id
    Identificador numerico del recurso.

.EXAMPLE
    Remove-BookStackShelf -Id 1 -WhatIf

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Remove-BookStackShelf {

    [CmdletBinding(
        SupportsShouldProcess,
        ConfirmImpact = "High"
    )]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateRange(1, 2147483647)]
        [int]$Id
    )

    process {

        if ($PSCmdlet.ShouldProcess($Id, "Eliminar estanteria")) {

            $null = Invoke-BookStackApi `
                -Endpoint "shelves/$Id" `
                -Method DELETE
        }
    }
}