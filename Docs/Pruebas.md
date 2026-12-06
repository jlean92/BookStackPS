# Registro de pruebas

## Información general

- Producto: BookStackPS
- Versión: 1.0.0
- Fecha de validación: 07/12/2026
- Estado: Superado

## Entorno

- Windows PowerShell 5.1.26100.10068
- PowerShell 7.7.0
- BookStack 26.09.3
- MySQL 8.4.11
- Comunicación HTTPS

## Resultados

| Fase | Área | Resultado |
|---|---|---|
| BS-01 | API y autenticación | PASS |
| BS-02 | Estructura del módulo | PASS |
| BS-03 | Conexión y núcleo HTTP | PASS |
| BS-04 | Estanterías | 8/8 |
| BS-05 | Libros | 11/11 |
| BS-06 | Capítulos | 11/11 |
| BS-07 | Páginas | 12/12 |
| BS-08 | Búsqueda y exportación | 13/13 |
| BS-09 | Sincronización | 11/11 |
| BS-10 | Pruebas generales | 14/14 |

Total de pruebas contabilizadas BS-04 a BS-10: 80/80.

## Incidencias detectadas

### BS-09-001

Descripción:

La sincronización devolvía Updated aunque el contenido
Markdown no hubiese cambiado.

Causa:

BookStack eliminaba el salto de línea final del documento.

Resolución:

Normalización de los saltos de línea finales antes
de comparar el contenido local y remoto.

Estado: Resuelta y validada.

## Compatibilidad

| Entorno | Resultado |
|---|---|
| Windows PowerShell 5.1 | PASS |
| PowerShell 7.7.0 | PASS |

Se han validado las operaciones básicas de importación,
autenticación, consulta y desconexión en ambas versiones.

No se han repetido exhaustivamente todas las pruebas
funcionales en cada versión de PowerShell.

## Conclusión

Las pruebas funcionales y generales planificadas
han sido superadas.

El módulo queda preparado para su empaquetado
y publicación como versión 1.0.0.