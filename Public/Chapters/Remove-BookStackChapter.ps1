function Remove-BookStackChapter {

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

        if ($PSCmdlet.ShouldProcess($Id, "Eliminar capitulo")) {

            $null = Invoke-BookStackApi `
                -Endpoint "chapters/$Id" `
                -Method DELETE
        }
    }
}