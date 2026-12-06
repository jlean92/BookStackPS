function Remove-BookStackBook {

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

        if ($PSCmdlet.ShouldProcess($Id, "Eliminar libro y su contenido")) {

            $null = Invoke-BookStackApi `
                -Endpoint "books/$Id" `
                -Method DELETE
        }
    }
}