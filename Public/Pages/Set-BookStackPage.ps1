<#
.SYNOPSIS
    Modifica o traslada una pagina.

.DESCRIPTION
    Modifica el contenido, nombre, prioridad o ubicacion de una pagina.

.PARAMETER Id
    Identificador numerico del recurso.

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
    Set-BookStackPage -Id 1 -Markdown "# Contenido actualizado"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.0
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Set-BookStackPage {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateRange(1, 2147483647)]
        [int]$Id,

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

    process {

        $HasBook = $PSBoundParameters.ContainsKey("BookId")
        $HasChapter = $PSBoundParameters.ContainsKey("ChapterId")

        if ($HasBook -and $HasChapter) {
            throw "No puedes indicar BookId y ChapterId simultaneamente."
        }

        $HasMarkdown = $PSBoundParameters.ContainsKey("Markdown")
        $HasHtml = $PSBoundParameters.ContainsKey("Html")

        if ($HasMarkdown -and $HasHtml) {
            throw "No puedes indicar Markdown y HTML simultaneamente."
        }

        $Body = @{}

        if ($PSBoundParameters.ContainsKey("Name")) {
            $Body["name"] = $Name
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

        if ($Body.Count -eq 0) {
            throw "Debes indicar al menos un campo para modificar."
        }

        if ($PSCmdlet.ShouldProcess($Id, "Modificar pagina")) {

            Invoke-BookStackApi `
                -Endpoint "pages/$Id" `
                -Method PUT `
                -Body $Body
        }
    }
}