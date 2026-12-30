# Blood: ejercicios de menor a mayor dificultad

Repositorio de práctica en español con **12 ejercicios en 6 niveles**, funciones por completar y tests ejecutables. Preparado y comprobado con **Blood 0.0.26 en Windows x86-64**.

Blood sigue en pre-alpha: una actualización puede cambiar sintaxis y APIs. Consulta [instalación](docs/INSTALACION.md) si todavía no tienes el compilador.

## Empezar

```powershell
cd F:\proyectos\blood-practicas
.\scripts\practicar.ps1
.\scripts\practicar.ps1 -Ejercicio 1
```

El primer comando lista la ruta de aprendizaje. El segundo comprueba el código y ejecuta solamente los tests del ejercicio 01. El selector usa VM salvo para el ejercicio 11, que necesita ejecución nativa en Windows incluso con MemFs.

**Los ejercicios empiezan sin resolver.** Sus tests fallan hasta que completas `ejercicio.blood`; eso forma parte de la práctica. `blood check` debe pasar desde el inicio. `blood test` sin filtro ejecuta todos los ejercicios, incluidos los pendientes, y por eso no empezará en verde.

Sin el script de PowerShell, desde la raíz:

```powershell
blood check
blood test -k e01_ --engine vm
```

## Ruta de aprendizaje

| Ejercicio | Nivel | Tema |
|---|---|---|
| 01 | 01 | [Funciones y tipos](niveles/01-fundamentos/01-doble/README.md) |
| 02 | 01 | [Condicionales](niveles/01-fundamentos/02-maximo/README.md) |
| 03 | 02 | [Acumuladores y rangos](niveles/02-ciclos/03-pares/README.md) |
| 04 | 02 | [Casos límite](niveles/02-ciclos/04-factorial/README.md) |
| 05 | 03 | [Estructuras](niveles/03-modelado/05-subtotal/README.md) |
| 06 | 03 | [Enums y match](niveles/03-modelado/06-envio/README.md) |
| 07 | 04 | [Préstamo mutable](niveles/04-prestamos/07-retiro/README.md) |
| 08 | 04 | [Vistas sin copias](niveles/04-prestamos/08-vista/README.md) |
| 09 | 05 | [Option](niveles/05-errores/09-division/README.md) |
| 10 | 05 | [Fallos tipados](niveles/05-errores/10-porcentaje/README.md) |
| 11 | 06 | [Sistema de archivos simulado](niveles/06-efectos-y-propiedades/11-configuracion/README.md) |
| 12 | 06 | [Pruebas generativas](niveles/06-efectos-y-propiedades/12-paginacion/README.md) |

## Cómo practicar

1. Lee el enunciado y los tests del ejercicio actual.
2. Ejecuta sus tests para observar el estado inicial.
3. Completa la función sin cambiar su firma.
4. Añade un caso propio y vuelve a probar.
5. Explica tu solución en una nota y marca [PROGRESO.md](PROGRESO.md).
6. Guarda un commit por ejercicio, por ejemplo `feat(e01): implementa doble`.

Las pistas son opcionales. El repositorio no contiene soluciones completas para los ejercicios. Los tres ejemplos de la sesión inicial se conservan en `ejercicios.blood`; puedes usarlos como referencia.

## Herramientas

```powershell
.\scripts\practicar.ps1 -Ejercicio 7 -Accion check
.\scripts\practicar.ps1 -Ejercicio 7 -Motor native
blood test -k e12_ --engine vm --seeds 100
blood test -k greets
blood run
blood guide language
blood guide ownership
blood guide effects
blood guide testing
```

`-Accion check` comprueba todo el paquete sin ejecutar tests. El programa de `blood run` sigue siendo el saludo inicial; los ejercicios se practican mediante sus tests. `-Motor native` requiere LLVM y las herramientas C++ de Windows. Se selecciona automáticamente para el ejercicio 11; los demás usan VM por defecto.

## Después del ejercicio 12

Construye el [mini inventario](docs/PROYECTO-FINAL.md), que combina estructuras, colecciones, errores y persistencia simulada.

## Estructura

- `niveles/`: enunciados, funciones pendientes y tests.
- `scripts/`: selector de ejercicios para PowerShell, sin dependencias adicionales.
- `docs/`: instalación y proyecto final.
- `PROGRESO.md`: seguimiento manual de tu aprendizaje.
- `main.blood`, `ejercicios.blood`, `ejercicios_tests.blood`: ejemplos iniciales conservados.

## Documentación de referencia

- [Blood](https://blood-lang.org/)
- [Guías de Blood 0.0.26](https://github.com/anomalyco/blood/tree/v0.0.26/docs/guide)
- [Notas de versión](https://github.com/anomalyco/blood/releases/tag/v0.0.26)

Proyecto educativo independiente, sin afiliación con Anomaly. Comprobado en Windows; no se han validado aquí otros sistemas.

## Licencia

[MIT](LICENSE). Consulta la [validación inicial](docs/VALIDACION.md).
