# BookStackPS
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%20%7C%207-blue)](https://github.com/PowerShell/PowerShell)

Módulo de PowerShell para administrar y automatizar
la documentación de BookStack mediante su API REST.

## Versión

1.0.0

## Características

- Gestión de conexiones y autenticación mediante tokens.
- Administración de estanterías, libros, capítulos y páginas.
- Gestión de asociaciones entre libros y estanterías.
- Paginación automática.
- Búsqueda global y por ubicación.
- Exportación Markdown, HTML, PDF y texto plano.
- Sincronización de archivos Markdown locales.
- Detección de cambios y prevención de duplicados.
- Gestión centralizada de errores HTTP.
- Soporte WhatIf y Confirm en operaciones de modificación.
- Sin dependencias externas obligatorias.

## Requisitos

- Windows PowerShell 5.1 o PowerShell 7.
- Instancia de BookStack con API REST habilitada.
- Acceso HTTPS.
- Token API con los permisos necesarios.

## Instalación

Descarga la versión correspondiente desde GitHub Releases.

Extrae el módulo en uno de los directorios incluidos
en la variable de entorno PSModulePath.

Importa el módulo:

```powershell
Import-Module BookStackPS
```

## Inicio rápido

### Conectar

```powershell
Connect-BookStack -Url "https://bookstack.example.com"
```

Introduce el Token ID como usuario y el Token Secret
como contraseña.

### Consultar documentación

```powershell
Get-BookStackShelf
Get-BookStackBook
Get-BookStackChapter
Get-BookStackPage
```

### Crear documentación

```powershell
$Book = New-BookStackBook -Name "Documentacion tecnica"

$Chapter = New-BookStackChapter `
    -BookId $Book.id `
    -Name "Infraestructura"

New-BookStackPage `
    -ChapterId $Chapter.id `
    -Name "Servidor" `
    -Markdown "# Documentacion del servidor"
```

### Sincronizar un archivo Markdown

```powershell
Sync-BookStackPage `
    -Path ".\Servidor.md" `
    -ChapterId $Chapter.id
```

### Buscar documentación

```powershell
Search-BookStack -Query "Servidor"
```

### Exportar una página

```powershell
Export-BookStackPage `
    -Id 1 `
    -Format Markdown `
    -Path ".\Servidor.md"
```

### Desconectar

```powershell
Disconnect-BookStack
```

## Seguridad

Las credenciales se mantienen en memoria durante
la conexión y no se almacenan de forma persistente.

El módulo exige conexiones HTTPS y utiliza la
validación de certificados del sistema.

Los permisos efectivos dependen del usuario asociado
al token API de BookStack.

## Documentación

- [Instalación](Docs/Instalacion.md)
- [Manual de uso](Docs/Manual-de-uso.md)
- [Arquitectura](Docs/Arquitectura.md)
- [Pruebas](Docs/Pruebas.md)
- [Historial de cambios](CHANGELOG.md)

## Autor

Jorge Leon

## Repositorio

https://github.com/jlean92/BookStackPS

## Licencia

BookStackPS se distribuye bajo la licencia MIT.

Consulta el archivo [LICENSE](LICENSE) para más información.

## Disclaimer

BookStackPS is an independent community project and is not officially
affiliated with or endorsed by BookStack.