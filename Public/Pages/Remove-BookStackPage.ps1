function Remove-BookStackPage {

    [CmdletBinding(
        SupportsShouldProcess,
        ConfirmImpact = "High"
    )]
    param(
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateRange(1, 2147483647)]
        [int]$Id
    )

    process {

        if ($PSCmdlet.ShouldProcess($Id, "Eliminar pagina")) {

            $null = Invoke-BookStackApi `
                -Endpoint "pages/$Id" `
                -Method DELETE
        }
    }
}