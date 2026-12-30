# Validación actual · Blood 0.0.28

Entorno ejecutado: Windows x86-64, PowerShell 7.7, LLVM 23.1.7 y Visual Studio Build Tools 2022. El pin y el compilador instalado son 0.0.28.

La evidencia por ejercicio, comandos y alcance está en [MIGRACION-0.0.28.md](MIGRACION-0.0.28.md). La [auditoría original](AUDITORIA.md) conserva su contexto histórico de 0.0.26.

| Comprobación | Resultado observado |
|---|---|
| Sintaxis y tipos de las 12 plantillas | blood check correcto |
| Lint | Código 0; dos consejos esperados en plantillas de 10 y 11 |
| Retos con referencias, usando el selector real | 31 bloques aprobados; 12/12 en la copia temporal |
| Plantillas sin resolver | Los 12 ejercicios fallan como corresponde, sin rechazo por sintaxis o motor |
| Curso completo con referencias en native | 43 bloques aprobados |
| Conceptos y ejemplos iniciales en VM | 7 + 5 bloques aprobados |
| Matriz ampliada de contratos en release | 58 bloques aprobados |
| Errores deliberados | 12 variantes incorrectas rechazadas por los tests del curso |
| Ownership negativo | 3 programas rechazados con diagnóstico esperado |
| Herramientas, catálogo, enlaces e higiene documental | 27 comprobaciones aprobadas |
| Compilación y ejecución | .exe y blood run correctos |
| Conservación de los retos | Las 12 implementaciones mantienen contenido idéntico y progreso 0/12 |

## Interpretar los resultados

Los casos correctos e incorrectos se ejecutaron en copias temporales, sin publicar soluciones ni marcar tu progreso. Un blood test global rojo es esperado mientras haya plantillas pendientes.

La matriz repite los dominios completos de doble y paginación hasta 1,000,000 incluido, factorial hasta 20 y las tres variantes de envío. Los demás ejercicios tienen casos de frontera y muestras; no se recorrieron todos los valores posibles de u64.

La validación no certifica comprensión, ausencia de copias, seguridad del compilador ni compatibilidad con otros sistemas operativos. Añade casos propios y revisa la implementación. No se añadió CI ni se requieren servicios externos.
