<#
.SYNOPSIS
    Busca contenido en la documentacion.

.DESCRIPTION
    Realiza busquedas globales o limitadas a un libro o capitulo. Devuelve los resultados y metadatos de paginacion.

.PARAMETER Query
    Expresion de busqueda.

.PARAMETER BookId
    Identificador del libro.

.PARAMETER ChapterId
    Identificador del capitulo.

.PARAMETER Count
    Numero de resultados por pagina.

.PARAMETER Page
    Numero de pagina de resultados.

.EXAMPLE
    Search-BookStack -Query "Linux"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Search-BookStack {

    [CmdletBinding(DefaultParameterSetName = "Global")]
    param(
        [Parameter(Mandatory, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$Query,

        [Parameter(ParameterSetName = "ByBook")]
        [ValidateRange(1, 2147483647)]
        [int]$BookId,

        [Parameter(ParameterSetName = "ByChapter")]
        [ValidateRange(1, 2147483647)]
        [int]$ChapterId,

        [ValidateRange(1, 100)]
        [int]$Count = 20,

        [ValidateRange(1, 2147483647)]
        [int]$Page = 1
    )

    $Endpoint = switch ($PSCmdlet.ParameterSetName) {

        "ByBook" {
            "search/book/$BookId"
        }

        "ByChapter" {
            "search/chapter/$ChapterId"
        }

        default {
            "search"
        }
    }

    $Response = Invoke-BookStackApi `
        -Endpoint $Endpoint `
        -Query @{
            query = $Query
            count = $Count
            page  = $Page
        }

    $Response
}