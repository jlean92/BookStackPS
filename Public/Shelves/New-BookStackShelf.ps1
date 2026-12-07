<#
.SYNOPSIS
    Crea una nueva estanteria.

.DESCRIPTION
    Crea una nueva estanteria.
    Utiliza la API REST de BookStack.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER Description
    Descripcion del recurso.

.PARAMETER BookIds
    Identificadores de los libros.

.EXAMPLE
    New-BookStackShelf -Name "Infraestructura"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function New-BookStackShelf {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [string]$Description,

        [int[]]$BookIds
    )

    $Body = @{
        name = $Name
    }

    if ($PSBoundParameters.ContainsKey("Description")) {
        $Body["description"] = $Description
    }

    if ($PSBoundParameters.ContainsKey("BookIds")) {
        $Body["books"] = @($BookIds)
    }

    if ($PSCmdlet.ShouldProcess($Name, "Crear estanteria")) {

        Invoke-BookStackApi `
            -Endpoint "shelves" `
            -Method POST `
            -Body $Body
    }
}
