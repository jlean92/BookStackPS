<#
.SYNOPSIS
    Elimina un libro.

.DESCRIPTION
    Elimina el libro y puede afectar a los capitulos y paginas contenidos.

.PARAMETER Id
    Identificador numerico del recurso.

.EXAMPLE
    Remove-BookStackBook -Id 1 -WhatIf

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Remove-BookStackBook {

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

        if ($PSCmdlet.ShouldProcess($Id, "Eliminar libro y su contenido")) {

            $null = Invoke-BookStackApi `
                -Endpoint "books/$Id" `
                -Method DELETE
        }
    }
}