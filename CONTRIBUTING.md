# Aportar a la ruta

El objetivo es aprender de forma gradual con Blood 0.0.26. Una buena incorporación enseña un concepto, tiene límites explícitos y permite comprobar avance sin revelar la solución.

Consulta el [código de conducta](CODE_OF_CONDUCT.md). Para dudas o errores usa los formularios de issues; para información sensible consulta [SECURITY.md](SECURITY.md).

## Un ejercicio debe incluir

- Objetivo, dominio de entradas y resultado observable.
- Conceptos previos y enlace a la introducción de nivel.
- Firma estable, namespace propio y una implementación provisional que compile.
- Tests con éxito, frontera y rechazo cuando corresponda.
- Tres pistas crecientes: pregunta conceptual, herramienta disponible y estrategia.
- Una extensión opcional y una pregunta para explicar la solución.

No añadas dependencia entre implementaciones de retos: cada ejercicio se resuelve por separado. Conserva los ids y prefijos existentes; otras personas pueden estar trabajando sobre ellos.

## Mantener sincronizado

Actualiza el catálogo `scripts/ejercicios.json`, la ruta en README, PROGRESO.md y la navegación del nivel. Cada entrada requiere Id, Nivel, Titulo, Carpeta, Motor, Concepto, Prerequisitos y tres Pistas. Los Prerequisitos documentan la ruta; no bloquean el selector.

## Comprobar una propuesta

```powershell
blood check
blood test -k concepto_ --engine vm
.\scripts\probar-herramientas.ps1
.\scripts\practicar.ps1 -Ejercicio 1
```

El último comando debe fallar por una aserción si el ejercicio sigue sin resolver; no por un error de tipos o de motor. Para el 11 usa native. Comprueba los tests con una implementación correcta en una copia temporal y no incluyas esa solución en el cambio.

No debilites tests para ocultar fallos. Tampoco consideres `blood test` global un control que deba estar verde con todas las plantillas pendientes. Documenta qué comprobaste realmente.

Usa commits pequeños, por ejemplo `docs(nivel02): aclara los rangos exclusivos`.

## Lint educativo

Ejecuta `blood lint`. `blood-lint.json` permite únicamente `unwired_export` porque estos exports se ejercitan desde tests, y documenta `Linea` como affine. Los consejos `unused_fails` y `unused_needs` de las plantillas no se corrigen eliminando sus contratos. No añadas reglas a allow sin justificarlo; el resto de advertencias debe revisarse.
