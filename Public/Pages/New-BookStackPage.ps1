<#
.SYNOPSIS
    Crea una pagina Markdown o HTML.

.DESCRIPTION
    Crea una pagina en un libro o capitulo. Markdown y Html son mutuamente excluyentes.

.PARAMETER Name
    Nombre del recurso.

.PARAMETER BookId
    Identificador del libro.

.PARAMETER ChapterId
    Identificador del capitulo.

.PARAMETER Markdown
    Contenido en formato Markdown.

.PARAMETER Html
    Contenido en formato HTML.

.PARAMETER Priority
    Prioridad de ordenacion del recurso.

.EXAMPLE
    New-BookStackPage -BookId 1 -Name "Servidor" -Markdown "# Servidor"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.0
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function New-BookStackPage {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [ValidateLength(1, 255)]
        [string]$Name,

        [ValidateRange(1, 2147483647)]
        [int]$BookId,

        [ValidateRange(1, 2147483647)]
        [int]$ChapterId,

        [AllowEmptyString()]
        [string]$Markdown,

        [AllowEmptyString()]
        [string]$Html,

        [int]$Priority
    )

    $HasBook = $PSBoundParameters.ContainsKey("BookId")
    $HasChapter = $PSBoundParameters.ContainsKey("ChapterId")

    if ($HasBook -eq $HasChapter) {
        throw "Debes indicar BookId o ChapterId, pero no ambos."
    }

    $HasMarkdown = $PSBoundParameters.ContainsKey("Markdown")
    $HasHtml = $PSBoundParameters.ContainsKey("Html")

    if ($HasMarkdown -and $HasHtml) {
        throw "No puedes indicar Markdown y HTML simultaneamente."
    }

    $Body = @{
        name = $Name
    }

    if ($HasBook) {
        $Body["book_id"] = $BookId
    }

    if ($HasChapter) {
        $Body["chapter_id"] = $ChapterId
    }

    if ($HasMarkdown) {
        $Body["markdown"] = $Markdown
    }

    if ($HasHtml) {
        $Body["html"] = $Html
    }

    if ($PSBoundParameters.ContainsKey("Priority")) {
        $Body["priority"] = $Priority
    }

    if ($PSCmdlet.ShouldProcess($Name, "Crear pagina")) {

        Invoke-BookStackApi `
            -Endpoint "pages" `
            -Method POST `
            -Body $Body
    }
}