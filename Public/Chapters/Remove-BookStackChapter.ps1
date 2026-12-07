<#
.SYNOPSIS
    Elimina un capitulo.

.DESCRIPTION
    Elimina el capitulo y puede afectar a sus paginas.

.PARAMETER Id
    Identificador numerico del recurso.

.EXAMPLE
    Remove-BookStackChapter -Id 1 -WhatIf

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Remove-BookStackChapter {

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

        if ($PSCmdlet.ShouldProcess($Id, "Eliminar capitulo")) {

            $null = Invoke-BookStackApi `
                -Endpoint "chapters/$Id" `
                -Method DELETE
        }
    }
}