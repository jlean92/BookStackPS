<#
.SYNOPSIS
    Elimina una pagina.

.DESCRIPTION
    Elimina una pagina.
    Utiliza la API REST de BookStack.

.PARAMETER Id
    Identificador numerico del recurso.

.EXAMPLE
    Remove-BookStackPage -Id 1 -WhatIf

.NOTES
    Modulo: BookStackPS
    Version: 1.0.0
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Remove-BookStackPage {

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

        if ($PSCmdlet.ShouldProcess($Id, "Eliminar pagina")) {

            $null = Invoke-BookStackApi `
                -Endpoint "pages/$Id" `
                -Method DELETE
        }
    }
}