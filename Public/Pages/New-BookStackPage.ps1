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