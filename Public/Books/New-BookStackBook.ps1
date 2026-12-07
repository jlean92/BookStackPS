<#
.SYNOPSIS
    Crea un nuevo libro.

.DESCRIPTION
    Crea un nuevo libro.
    Utiliza la API REST de BookStack.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER Description
    Descripcion del recurso.

.EXAMPLE
    New-BookStackBook -Name "Servidores"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function New-BookStackBook {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [string]$Description
    )

    $Body = @{
        name = $Name
    }

    if ($PSBoundParameters.ContainsKey("Description")) {
        $Body["description"] = $Description
    }

    if ($PSCmdlet.ShouldProcess($Name, "Crear libro")) {

        Invoke-BookStackApi `
            -Endpoint "books" `
            -Method POST `
            -Body $Body
    }
}