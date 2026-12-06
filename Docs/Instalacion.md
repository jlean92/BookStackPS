# Instalación y configuración de BookStackPS

## 1. Requisitos

- Windows PowerShell 5.1 o PowerShell 7.
- Una instancia de BookStack accesible mediante HTTPS.
- Una cuenta de BookStack con permisos de acceso a la API.
- Un Token ID y un Token Secret válidos.

BookStackPS no requiere módulos externos adicionales.

## 2. Instalación desde GitHub Releases

Descargar el paquete ZIP correspondiente a la versión deseada desde:

https://github.com/jlean92/BookStackPS/releases

El repositorio es privado, por lo que es necesario disponer de permisos de acceso.

Ejecutar los siguientes comandos desde el directorio donde se encuentre el ZIP:

```powershell
$ModulesPath = Join-Path `
    (Split-Path -Parent $PROFILE.CurrentUserAllHosts) `
    "Modules"

New-Item -ItemType Directory -Path $ModulesPath -Force | Out-Null

Expand-Archive `
    -Path ".\BookStackPS-1.0.0.zip" `
    -DestinationPath $ModulesPath `
    -Force

Import-Module BookStackPS -Force
```

La instalación se realiza para el usuario actual. Si se desea utilizar el módulo en Windows PowerShell 5.1 y PowerShell 7, deberá instalarse desde ambas consolas.

## 3. Instalación desde el repositorio

```powershell
git clone https://github.com/jlean92/BookStackPS.git

Set-Location BookStackPS

Import-Module .\BookStackPS.psd1 -Force
```

Este procedimiento está orientado al desarrollo y las pruebas.

## 4. Verificación de la instalación

```powershell
Get-Module BookStackPS -ListAvailable

Import-Module BookStackPS

Get-Command -Module BookStackPS
```

La versión 1.0.0 dispone de 24 funciones públicas.

## 5. Configuración de BookStack

Para utilizar la API es necesario generar un token de acceso:

1. Iniciar sesión en BookStack.
2. Acceder a la configuración del perfil.
3. Localizar el apartado de tokens API.
4. Crear un nuevo token.
5. Guardar de forma segura el Token ID y el Token Secret.

La cuenta debe disponer de los permisos necesarios para realizar las operaciones requeridas.

## 6. Establecimiento de la conexión

```powershell
Connect-BookStack -Url "https://bookstack.example.com"
```

El módulo solicitará las credenciales interactivamente.

- Usuario: Token ID.
- Contraseña: Token Secret.

También es posible proporcionar un objeto PSCredential:

```powershell
$Credential = Get-Credential

Connect-BookStack `
    -Url "https://bookstack.example.com" `
    -Credential $Credential
```

Las credenciales se mantienen en memoria durante la sesión y no se almacenan de forma persistente.

## 7. Validación de la conexión

```powershell
Get-BookStackConnection

Get-BookStackShelf