function Remove-BookStackShelf {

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

        if ($PSCmdlet.ShouldProcess($Id, "Eliminar estanteria")) {

            $null = Invoke-BookStackApi `
                -Endpoint "shelves/$Id" `
                -Method DELETE
        }
    }
}