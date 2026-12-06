function Invoke-BookStackApi {

    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Endpoint,

        [ValidateSet("GET", "POST", "PUT", "DELETE", "PATCH")]
        [string]$Method = "GET",

        [hashtable]$Body,

        [hashtable]$Query,
        [string]$OutFile
    )

    if ($null -eq $script:BookStackConnection) {
        throw "No hay una conexión activa. Ejecuta Connect-BookStack."
    }

    $Endpoint = $Endpoint.TrimStart("/")

    $Uri = "$($script:BookStackConnection.Url)/api/$Endpoint"

    if ($Query -and $Query.Count -gt 0) {

        $QueryString = foreach ($Key in $Query.Keys) {

            $EncodedKey = [Uri]::EscapeDataString(
                [string]$Key
            )

            $EncodedValue = [Uri]::EscapeDataString(
                [string]$Query[$Key]
            )

            "$EncodedKey=$EncodedValue"
        }

        $Uri += "?" + ($QueryString -join "&")
    }

    $Credential = $script:BookStackConnection.Credential

    $Headers = @{
        Authorization = "Token $($Credential.UserName):$($Credential.GetNetworkCredential().Password)"
        Accept        = "application/json"
    }

    $Parameters = @{
        Uri         = $Uri
        Method      = $Method
        Headers     = $Headers
        ErrorAction = "Stop"
        TimeoutSec  = 30
        MaximumRedirection = 0
    }

    if ($PSBoundParameters.ContainsKey("Body")) {

        $Parameters.ContentType = "application/json; charset=utf-8"

        $Parameters.Body = [System.Text.Encoding]::UTF8.GetBytes(
            ($Body | ConvertTo-Json -Depth 20 -Compress)
        )
    }
    if ($PSBoundParameters.ContainsKey("OutFile")) {
        $Parameters["OutFile"] = $OutFile
        $Headers["Accept"] = "*/*"
    }

    try {

        Write-Verbose "$Method $Uri"

        Invoke-RestMethod @Parameters

    }
    catch {

        $StatusCode = $null

        if ($_.Exception.Response) {
            $StatusCode = [int]$_.Exception.Response.StatusCode
        }

        $Message = switch ($StatusCode) {
            400 { "Solicitud incorrecta." }
            401 { "Credenciales incorrectas o token caducado." }
            403 { "Permisos insuficientes." }
            404 { "Recurso no encontrado." }
            422 { "Error de validación de datos." }
            429 { "Límite de peticiones superado." }
            500 { "Error interno de BookStack." }
            502 { "Error de comunicación con BookStack." }
            503 { "Servicio no disponible." }
            default { $_.Exception.Message }
        }

        throw "BookStack API [$Method $Endpoint] - $StatusCode $Message"
    }
}