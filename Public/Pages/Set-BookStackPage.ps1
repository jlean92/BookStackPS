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