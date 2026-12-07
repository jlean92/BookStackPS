<#
.SYNOPSIS
    Exporta una pagina a un archivo local.

.DESCRIPTION
    Descarga una pagina mediante un archivo temporal. Protege los archivos existentes salvo que se utilice Force.

.PARAMETER Id
    Identificador numerico del recurso.

.PARAMETER Format
    Formato de exportacion: Markdown, Html, Pdf o PlainText.

.PARAMETER Path
    Ruta del archivo o directorio local.

.PARAMETER Force
    Permite sobrescribir archivos existentes.

.EXAMPLE
    Export-BookStackPage -Id 1 -Format Pdf -Path ".\Documento.pdf"

.NOTES
    Modulo: BookStackPS
    Version: 1.0.1
    Autor: Jorge Leon

.LINK
    https://github.com/jlean92/BookStackPS
#>
function Export-BookStackPage {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateRange(1, 2147483647)]
        [int]$Id,

        [ValidateSet("Markdown", "Html", "Pdf", "PlainText")]
        [string]$Format = "Markdown",

        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Path,

        [switch]$Force
    )

    process {

        $Extension = switch ($Format) {
            "Markdown"  { ".md" }
            "Html"      { ".html" }
            "Pdf"       { ".pdf" }
            "PlainText" { ".txt" }
        }

        $FullPath = $ExecutionContext.SessionState.Path.
            GetUnresolvedProviderPathFromPSPath($Path)

        if (Test-Path -LiteralPath $FullPath -PathType Container) {

            $Page = Get-BookStackPage -Id $Id

            $FileName = $Page.name

            foreach ($Character in [IO.Path]::GetInvalidFileNameChars()) {
                $FileName = $FileName.Replace(
                    [string]$Character,
                    "_"
                )
            }

            $FullPath = Join-Path `
                -Path $FullPath `
                -ChildPath "$FileName$Extension"
        }
        elseif (-not [IO.Path]::GetExtension($FullPath)) {

            $FullPath += $Extension
        }

        $ParentDirectory = Split-Path -Parent $FullPath

        if (-not (Test-Path -LiteralPath $ParentDirectory -PathType Container)) {
            throw "El directorio de destino no existe."
        }

        if ((Test-Path -LiteralPath $FullPath) -and -not $Force) {
            throw "El archivo ya existe. Utiliza -Force para sobrescribirlo."
        }

        if ($PSCmdlet.ShouldProcess(
            $FullPath,
            "Exportar pagina $Id en formato $Format"
        )) {

            $TemporaryFile = Join-Path `
                -Path $ParentDirectory `
                -ChildPath "$([Guid]::NewGuid()).tmp"

            try {

                $null = Invoke-BookStackApi `
                    -Endpoint "pages/$Id/export/$($Format.ToLowerInvariant())" `
                    -OutFile $TemporaryFile

                Move-Item `
                    -LiteralPath $TemporaryFile `
                    -Destination $FullPath `
                    -Force:$Force `
                    -ErrorAction Stop

                Get-Item -LiteralPath $FullPath

            }
            finally {

                if (Test-Path -LiteralPath $TemporaryFile) {

                    Remove-Item `
                        -LiteralPath $TemporaryFile `
                        -Force
                }
            }
        }
    }
}