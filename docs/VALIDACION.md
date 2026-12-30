# Validación

Entorno: Windows x86-64, Blood 0.0.26, LLVM 23.1.7 y Visual Studio Build Tools 2022.

## Ruta guiada

- `blood check`: correcto con las 12 implementaciones todavía pendientes.
- Seis ejemplos comentados de nivel: sus siete bloques de test pasan tanto en VM como en native, incluido el caso generativo.
- Los 31 bloques de test de los retos pasan con implementaciones de referencia en una copia temporal independiente. Esas soluciones no se publican.
- Se agregaron siete bloques de casos límite sin quitar los tests originales: empates, rangos exclusivos, números grandes, bytes UTF-8, entradas inválidas y fronteras de paginación.
- `scripts/probar-herramientas.ps1`: 25 comprobaciones locales de catálogo, enlaces y comportamiento del selector. Usa un compilador simulado en un directorio temporal y no altera el progreso del alumno.
- Con Blood real, el selector registra correctamente un reto aprobado en VM y otro en native en una copia temporal. En el clon del alumno, el primer reto sigue fallando por la aserción esperada y continúa pendiente.
- Los cinco tests de los ejemplos originales pasan y el saludo inicial sigue ejecutándose.

## Punto de partida

Se comprobó que cada uno de los 12 filtros `eNN_` falla al menos una aserción con la implementación provisional, sin rechazo por compilación o motor. Ese comportamiento sigue siendo el objetivo de las plantillas.

## Revisión de contratos

Se hizo además una [auditoría individual](AUDITORIA.md) de dominios, casos límite, implementación de las herramientas y estructura comunitaria. El informe distingue muestras, recorridos completos, pruebas de mutación y limitaciones.

## Límites

Los tests son criterios mínimos para practicar; no prueban exhaustivamente todos los valores ni todas las reglas de estilo del enunciado. El seguimiento local comprueba una versión concreta de los archivos, no la comprensión ni la autoría de la solución. Añade casos propios y explica tus decisiones.

No se validaron aquí otros sistemas operativos. La prueba de herramientas usa archivos .cmd y está preparada para Windows. No se añadió CI ni se requieren servicios externos.
