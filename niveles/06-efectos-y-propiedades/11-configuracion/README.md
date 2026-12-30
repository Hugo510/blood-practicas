# 11. Sistema de archivos simulado

## Objetivo

Implementa `leer_limite(path: str) -> u64 needs { std.sys.Fs }`. Lee y recorta el texto, luego conviértelo a u64. Si falta el archivo o no es un entero válido, devuelve 25. El cero sí es válido.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 11
```

Alternativa directa:

```powershell
blood check
blood test -k e11_ --engine native
```

MemFs mantiene los archivos en memoria, pero esta versión de Blood en Windows requiere el motor nativo para ejecutar este test. El selector lo elige automáticamente.

## Pista opcional

<details>
<summary>Ver una pista</summary>

`std.sys.Fs.read_text`, `.trim()`, `std.num.parse_u64` y `??` son suficientes. Los tests usan MemFs: no escriben archivos reales.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Prueba un número negativo y un número mayor que u64.MAX: ambos deben devolver 25.
