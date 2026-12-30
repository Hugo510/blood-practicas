# Validación del punto de partida

Entorno: Windows x86-64, Blood 0.0.26, LLVM 23.1.7 y Visual Studio Build Tools 2022.

- `blood check`: correcto con todas las plantillas sin resolver.
- Cada uno de los 12 filtros `eNN_`: falla al menos una aserción con la implementación provisional. No se rechaza por errores de compilación ni de motor.
- En una copia temporal independiente, los 15 bloques de test de los ejercicios pasan con implementaciones de referencia usando el motor nativo. Esas implementaciones no se incluyen en el repositorio.
- El test generativo se ejecutó también en VM. El ejercicio 11 requiere native incluso con MemFs.
- El selector de PowerShell lista los 12 ejercicios y elige native para el 11.
- El programa de saludo original sigue ejecutándose.

Los tests son criterios mínimos para practicar; no prueban exhaustivamente todos los valores ni todas las reglas de estilo del enunciado. Añade casos propios y revisa tu implementación.
