<#
.SYNOPSIS
    Consulta las paginas disponibles.

.DESCRIPTION
    Consulta las paginas disponibles.
    Utiliza la API REST de BookStack.

.PARAMETER Id
    Identificador numerico del recurso.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER BookId
    Identificador del libro.

.PARAMETER ChapterId
    Identificador del capitulo.

.EXAMPLE
    Get-BookStackPage -ChapterId 1

.NOTES
    Modulo: BookStackPS
    Version: 1.0.0
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Get-BookStackPage {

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
        [int]$BookId,

        [Parameter(ParameterSetName = "List")]
        [ValidateRange(1, 2147483647)]
        [int]$ChapterId
    )

    if ($PSCmdlet.ParameterSetName -eq "ById") {

        Invoke-BookStackApi -Endpoint "pages/$Id"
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

    if ($PSBoundParameters.ContainsKey("ChapterId")) {
        $Query["filter[chapter_id]"] = $ChapterId
    }

    Get-BookStackPaginated `
        -Endpoint "pages" `
        -Query $Query
}