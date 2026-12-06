# Manual de uso de BookStackPS

Versión: 1.0.0

## 1. Conexión

| Función | Descripción |
|---|---|
| Connect-BookStack | Establecer conexión |
| Disconnect-BookStack | Cerrar conexión local |
| Get-BookStackConnection | Consultar estado |

```powershell
Connect-BookStack -Url "https://bookstack.example.com"
Get-BookStackConnection
Disconnect-BookStack
```

## 2. Estanterías

| Función | Descripción |
|---|---|
| Get-BookStackShelf | Consultar estanterías |
| New-BookStackShelf | Crear estantería |
| Set-BookStackShelf | Modificar estantería |
| Remove-BookStackShelf | Eliminar estantería |
| Add-BookStackShelfBook | Asociar libros |
| Remove-BookStackShelfBook | Desasociar libros |

```powershell
$Shelf = New-BookStackShelf -Name "Infraestructura"

Get-BookStackShelf
Get-BookStackShelf -Id $Shelf.id
Get-BookStackShelf -Name "Infraestructura"

Set-BookStackShelf `
    -Id $Shelf.id `
    -Description "Documentacion tecnica"
```

## 3. Libros

| Función | Descripción |
|---|---|
| Get-BookStackBook | Consultar libros |
| New-BookStackBook | Crear libro |
| Set-BookStackBook | Modificar libro |
| Remove-BookStackBook | Eliminar libro |

```powershell
$Book = New-BookStackBook -Name "Servidores"

Get-BookStackBook
Get-BookStackBook -Id $Book.id
Get-BookStackBook -Name "Servidores"

Add-BookStackShelfBook `
    -ShelfId $Shelf.id `
    -BookIds $Book.id

Get-BookStackBook -ShelfId $Shelf.id

Set-BookStackBook `
    -Id $Book.id `
    -Description "Administracion de servidores"

Remove-BookStackShelfBook `
    -ShelfId $Shelf.id `
    -BookIds $Book.id
```

Desasociar un libro de una estantería no elimina el libro.

## 4. Capítulos

| Función | Descripción |
|---|---|
| Get-BookStackChapter | Consultar capítulos |
| New-BookStackChapter | Crear capítulo |
| Set-BookStackChapter | Modificar capítulo |
| Remove-BookStackChapter | Eliminar capítulo |

```powershell
$Chapter = New-BookStackChapter `
    -BookId $Book.id `
    -Name "Linux"

Get-BookStackChapter -BookId $Book.id

Set-BookStackChapter `
    -Id $Chapter.id `
    -Description "Servidores Linux" `
    -Priority 1
```

## 5. Páginas

| Función | Descripción |
|---|---|
| Get-BookStackPage | Consultar páginas |
| New-BookStackPage | Crear página |
| Set-BookStackPage | Modificar página |
| Remove-BookStackPage | Eliminar página |
| Export-BookStackPage | Exportar página |
| Sync-BookStackPage | Sincronizar Markdown |

### Crear página Markdown

```powershell
$Page = New-BookStackPage `
    -ChapterId $Chapter.id `
    -Name "AlmaLinux" `
    -Markdown "# Configuracion de AlmaLinux"
```

### Crear página HTML

```powershell
New-BookStackPage `
    -BookId $Book.id `
    -Name "Inventario" `
    -Html "<h1>Inventario</h1>"
```

### Consultar páginas

```powershell
Get-BookStackPage
Get-BookStackPage -Id $Page.id
Get-BookStackPage -BookId $Book.id
Get-BookStackPage -ChapterId $Chapter.id
Get-BookStackPage -Name "AlmaLinux"
```

### Modificar contenido

```powershell
Set-BookStackPage `
    -Id $Page.id `
    -Markdown "# Configuracion actualizada"
```

### Trasladar una página

```powershell
Set-BookStackPage `
    -Id $Page.id `
    -BookId $Book.id
```

### Exportar documentación

Formatos disponibles:

- Markdown
- Html
- Pdf
- PlainText

```powershell
Export-BookStackPage `
    -Id $Page.id `
    -Format Pdf `
    -Path ".\AlmaLinux.pdf"
```

Utilizar Force para permitir la sobrescritura.

### Sincronizar documentación

```powershell
Sync-BookStackPage `
    -Path ".\AlmaLinux.md" `
    -ChapterId $Chapter.id
```

Resultados:

| Acción | Descripción |
|---|---|
| Created | Página creada |
| Updated | Página actualizada |
| Unchanged | Contenido sin cambios |

La sincronización es unidireccional.

El archivo local es la fuente de verdad y puede
sobrescribir modificaciones realizadas en BookStack.

## 6. Búsqueda

| Función | Descripción |
|---|---|
| Search-BookStack | Buscar documentación |

```powershell
Search-BookStack -Query "Linux"

Search-BookStack `
    -Query "Linux" `
    -BookId $Book.id

Search-BookStack `
    -Query "Linux" `
    -ChapterId $Chapter.id
```

### Paginación de búsquedas

```powershell
Search-BookStack `
    -Query "Linux" `
    -Count 20 `
    -Page 2
```

La función devuelve la respuesta completa de la API,
incluyendo los resultados y metadatos de paginación.

## 7. Eliminación de recursos

Simular una eliminación:

```powershell
Remove-BookStackPage -Id $Page.id -WhatIf
```

Eliminar solicitando confirmación:

```powershell
Remove-BookStackPage -Id $Page.id
```

Eliminar sin confirmación:

```powershell
Remove-BookStackPage -Id $Page.id -Confirm:$false
```

La eliminación de libros o capítulos puede afectar
a los recursos contenidos en ellos.

## 8. Gestión de errores

| Código HTTP | Significado |
|---|---|
| 400 | Solicitud incorrecta |
| 401 | Error de autenticación |
| 403 | Permisos insuficientes |
| 404 | Recurso inexistente |
| 422 | Error de validación |
| 429 | Límite de peticiones |
| 500 | Error interno del servidor |
| 502 | Error de puerta de enlace |
| 503 | Servicio no disponible |

Ejemplo:

```powershell
try {
    Get-BookStackPage -Id 100
}
catch {
    Write-Warning $_.Exception.Message
}
```

## 9. Ayuda integrada

```powershell
Get-Command -Module BookStackPS
Get-Help Sync-BookStackPage -Full
Get-Help Export-BookStackPage -Examples
```