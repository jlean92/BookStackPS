# Arquitectura de BookStackPS

## 1. Objetivo

Proporcionar una capa de abstracción PowerShell sobre
la API REST de BookStack, facilitando la administración
y automatización de documentación.

## 2. Estructura

```text
BookStackPS/
├── BookStackPS.psd1
├── BookStackPS.psm1
├── Public/
│   ├── Connection/
│   ├── Shelves/
│   ├── Books/
│   ├── Chapters/
│   ├── Pages/
│   └── Search/
├── Private/
│   ├── Invoke-BookStackApi.ps1
│   └── Get-BookStackPaginated.ps1
├── Tests/
├── Docs/
├── README.md
└── CHANGELOG.md
```

## 3. Carga del módulo

BookStackPS.psd1 define los metadatos, requisitos
y funciones públicas.

BookStackPS.psm1 inicializa el estado de conexión
y carga las funciones privadas y públicas.

Cada función se mantiene en un archivo independiente.

## 4. Gestión de conexiones

El estado de conexión se almacena en el ámbito
privado del módulo.

Contiene:

- URL del servidor.
- Objeto PSCredential.
- Fecha y hora de conexión.

La información de autenticación no se devuelve
mediante Get-BookStackConnection.

## 5. Núcleo HTTP

Invoke-BookStackApi centraliza:

- Construcción de URLs.
- Autenticación mediante tokens.
- Parámetros de consulta.
- Serialización JSON.
- Peticiones HTTP.
- Descarga de archivos.
- Gestión de errores.
- Tiempo máximo de espera.

Las funciones públicas no necesitan implementar
individualmente la comunicación HTTP.

## 6. Paginación

Get-BookStackPaginated recupera los resultados
mediante peticiones sucesivas utilizando count y offset.

Las búsquedas utilizan su propio mecanismo de
paginación mediante count y page.

## 7. Seguridad

- Conexiones HTTPS obligatorias.
- Validación de certificados.
- Redirecciones HTTP deshabilitadas.
- Credenciales mantenidas en memoria.
- Sin almacenamiento persistente de tokens.
- Funciones privadas no exportadas.
- Confirmación en operaciones destructivas.
- Protección de sobrescritura de archivos.

Los permisos efectivos son administrados por BookStack.

## 8. Sincronización

Sync-BookStackPage identifica documentos mediante
su nombre y ubicación.

Compara el contenido Markdown local con el remoto,
normalizando los saltos de línea.

Solo realiza actualizaciones cuando detecta cambios
o se utiliza el parámetro Force.

## 9. Exportación

Las páginas se descargan inicialmente en un archivo
temporal.

Una vez completada la descarga, el archivo se mueve
a la ubicación definitiva.

## 10. Limitaciones

- Una conexión activa por instancia del módulo.
- Sin sincronización bidireccional.
- Sin resolución automática de conflictos.
- Sin gestión de usuarios, roles o permisos.
- Sin reintentos HTTP automáticos.
- Sin garantías de atomicidad en operaciones
  concurrentes sobre asociaciones o sincronizaciones.
- Las exportaciones no sustituyen a las copias
  de seguridad completas de BookStack.