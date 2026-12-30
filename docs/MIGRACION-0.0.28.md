# Migración a Blood 0.0.28

Actualización desde 0.0.26 sobre la base `37467fe`. Entorno ejecutado: Windows x86-64, PowerShell 7.7, LLVM 23.1.7, Visual Studio Build Tools 2022 y SDK 10.0.19041.0.

## Instalación y pin

Se actualizó la instalación del usuario con el instalador oficial de la etiqueta v0.0.28. Se comprobó el SHA-256 del archivo Windows antes de instalar:

```text
096ab95093b94792736121437f43f5eed7a240d14030196c126db79dd1f6aa0b
```

El binario devuelve `blood 0.0.28 (#905363dd, store vintage #b6a0044a)`. El PATH persistente resuelve esa instalación. package.blood fija `toolchain: "0.0.28"`.

Se revisaron las hojas de migración de [0.0.27](https://github.com/anomalyco/blood/releases/tag/v0.0.27) y [0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28). Este proyecto no declara deps, test_deps ni Grant; no necesitó migraciones de paquetes. Las APIs utilizadas por el curso continuaron funcionando. No se ejecutó blood rewrite, que no está disponible para estas migraciones en Windows, ni se modificaron automáticamente los retos.

## Ejercicios, uno por uno

Las pruebas se ejecutaron en dos copias temporales: una con las plantillas originales y otra con implementaciones correctas de referencia. Las referencias no se publican.

| Ejercicio | Motor del selector | Bloques aprobados con referencia | Plantilla pendiente rechazada |
|---|---|---|---|
| 01 | vm | 1/1 | Sí |
| 02 | vm | 3/3 | Sí |
| 03 | vm | 3/3 | Sí |
| 04 | vm | 2/2 | Sí |
| 05 | vm | 3/3 | Sí |
| 06 | vm | 1/1 | Sí |
| 07 | vm | 3/3 | Sí |
| 08 | vm | 3/3 | Sí |
| 09 | vm | 2/2 | Sí |
| 10 | vm | 4/4 | Sí |
| 11 | native | 3/3 | Sí |
| 12 | vm | 3/3 | Sí |

Los 31 bloques de los retos pasaron con referencias; las 12 plantillas siguieron fallando al menos una aserción, sin rechazo por sintaxis ni motor. Con Blood real, el selector registró 12/12 únicamente en la copia de referencias y mostró el mensaje de fin de ruta.

## Ejemplos, límites y variantes incorrectas

- Los 43 bloques del curso completo con referencias —31 de retos, 7 de conceptos y 5 iniciales— pasaron con `--engine native`.
- Los 7 bloques de conceptos y los 5 iniciales también pasaron en VM.
- Una matriz ampliada de 58 bloques pasó con `--engine native --release`: los 43 anteriores, 12 bloques de contratos y 3 comprobaciones del parser decimal.
- Esa matriz repitió el recorrido de 1,000,001 entradas para doble y otras 1,000,001 para paginación, los 21 factoriales y las tres variantes de envío. Para los demás dominios repitió fronteras y muestras de la [auditoría original](AUDITORIA.md).
- Se introdujo una implementación incorrecta por ejercicio en la copia temporal. Las 12 compilaron y las 12 fueron rechazadas seleccionando exclusivamente el archivo de tests de su ejercicio, sin apoyarse en la matriz adicional.
- Se repitieron los casos negativos de ownership: use_after_move, view_escapes y live_view fueron rechazados con su diagnóstico correspondiente.

## Herramientas y ejecución local

- `blood check`: correcto.
- `blood lint`: código 0. Conserva dos consejos esperados de plantillas: unused_fails en 10 y unused_needs en 11. No se eliminaron esos contratos ni se desactivaron sus reglas.
- `scripts/probar-herramientas.ps1`: 27 comprobaciones aprobadas. El compilador simulado toma su versión del pin del manifiesto, y deriva otra versión para comprobar la invalidación de progreso.
- `blood build blood_practicas.main -o blood-practicas.exe`, ejecución del binario y `blood run`: correctos; imprimen el saludo inicial.
- Se compararon las huellas de las 12 implementaciones antes y después: contenido idéntico. El selector del clon del alumno muestra 0/12; ningún reto se marcó como resuelto por esta validación.
- Los binarios, cachés y progreso temporal permanecen fuera de Git. El historial de commits anterior se conserva; las rutas antiguas se corrigieron por portabilidad y presentación.

## Comprobaciones que puedes repetir sin resolver los retos

Desde la raíz del clon:

```powershell
blood --version
blood check
blood lint
blood test -k concepto_ --engine vm
blood test main.blood ejercicios.blood --engine vm
.\scripts\probar-herramientas.ps1
```

Un `blood test` global continuará fallando con las plantillas pendientes. Para repetir los éxitos de los 31 bloques o la matriz de contratos necesitas una copia con implementaciones correctas; el repositorio no incluye esas soluciones.

## Alcance

Esta revalidación se ejecutó en Windows. El uso directo desde macOS/Linux sigue documentado como alternativa no validada aquí. Tampoco equivale a una prueba formal del compilador ni a una comprobación exhaustiva de los dominios u64 completos. En el ejercicio 08, la ausencia de copias requiere revisar la implementación; los tests comparan valores y desempate.
