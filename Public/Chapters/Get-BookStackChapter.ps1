<#
.SYNOPSIS
    Consulta los capitulos disponibles.

.DESCRIPTION
    Consulta los capitulos disponibles.
    Utiliza la API REST de BookStack.

.PARAMETER Id
    Identificador numerico del recurso.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER BookId
    Identificador del libro.

.EXAMPLE
    Get-BookStackChapter -BookId 1

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Get-BookStackChapter {

    [CmdletBinding(DefaultParameterSetName = "List")]
    param(
        [Parameter(Mandatory, ParameterSetName = "ById")]
        [ValidateRange(1, 2147483647)]
        [int]$Id,

        [Parameter(ParameterSetName = "List")]
        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [Parameter(ParameterSetName = "List")]
        [ValidateRange(1, 2147483647)]
        [int]$BookId
    )

    if ($PSCmdlet.ParameterSetName -eq "ById") {

        Invoke-BookStackApi -Endpoint "chapters/$Id"
        return
    }

    $Query = @{
        sort = "+id"
    }

    if ($PSBoundParameters.ContainsKey("Name")) {
        $Query["filter[name]"] = $Name
    }

    if ($PSBoundParameters.ContainsKey("BookId")) {
        $Query["filter[book_id]"] = $BookId
    }

    Get-BookStackPaginated `
        -Endpoint "chapters" `
        -Query $Query
}