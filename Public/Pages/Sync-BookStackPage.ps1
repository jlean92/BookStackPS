function Sync-BookStackPage {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Path,

        [ValidateNotNullOrEmpty()]
        [string]$Name,

        [ValidateRange(1, 2147483647)]
        [int]$BookId,

        [ValidateRange(1, 2147483647)]
        [int]$ChapterId,

        [switch]$Force
    )

    $HasBook = $PSBoundParameters.ContainsKey("BookId")
    $HasChapter = $PSBoundParameters.ContainsKey("ChapterId")

    if ($HasBook -eq $HasChapter) {
        throw "Debes indicar BookId o ChapterId, pero no ambos."
    }

    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "El archivo indicado no existe."
    }

    $File = Get-Item -LiteralPath $Path

    if ($File.Extension -ne ".md") {
        throw "El archivo debe tener extension .md."
    }

    if (-not $Name) {
        $Name = $File.BaseName
    }

    $Markdown = Get-Content `
        -LiteralPath $File.FullName `
        -Raw `
        -Encoding UTF8 `
        -ErrorAction Stop

    if ($null -eq $Markdown) {
        $Markdown = ""
    }

    # Buscar la pagina en su ubicacion exacta

    if ($HasChapter) {

        $ExistingPages = @(
            Get-BookStackPage `
                -ChapterId $ChapterId `
                -Name $Name |
                Where-Object { $_.name -ceq $Name }
        )
    }
    else {

        $ExistingPages = @(
            Get-BookStackPage `
                -BookId $BookId `
                -Name $Name |
                Where-Object {
                    $_.name -ceq $Name -and
                    -not $_.chapter_id
                }
        )
    }

    if ($ExistingPages.Count -gt 1) {
        throw "Existen varias paginas con el mismo nombre y ubicacion."
    }

    # Crear la pagina si no existe

    if ($ExistingPages.Count -eq 0) {

        $Parameters = @{
            Name     = $Name
            Markdown = $Markdown
            Confirm  = $false
        }

        if ($HasChapter) {
            $Parameters["ChapterId"] = $ChapterId
        }
        else {
            $Parameters["BookId"] = $BookId
        }

        if ($PSCmdlet.ShouldProcess($Name, "Crear pagina")) {

            $Page = New-BookStackPage @Parameters

            return [PSCustomObject]@{
                Id     = $Page.id
                Name   = $Page.name
                Action = "Created"
                Path   = $File.FullName
            }
        }

        return
    }

    # Recuperar el contenido completo

    $Page = Get-BookStackPage -Id $ExistingPages[0].id

    # Normalizar saltos de linea

    $LocalContent = $Markdown.Replace("`r`n", "`n").TrimEnd("`r", "`n")
$RemoteContent = ([string]$Page.markdown).Replace("`r`n", "`n").TrimEnd("`r", "`n")

    # Comprobar si existen cambios

    if (
        -not $Force -and
        $Page.editor -eq "markdown" -and
        $LocalContent -ceq $RemoteContent
    ) {

        return [PSCustomObject]@{
            Id     = $Page.id
            Name   = $Page.name
            Action = "Unchanged"
            Path   = $File.FullName
        }
    }

    # Actualizar la pagina existente

    if ($PSCmdlet.ShouldProcess($Name, "Actualizar pagina")) {

        $Page = Set-BookStackPage `
            -Id $Page.id `
            -Markdown $Markdown `
            -Confirm:$false

        return [PSCustomObject]@{
            Id     = $Page.id
            Name   = $Page.name
            Action = "Updated"
            Path   = $File.FullName
        }
    }
}