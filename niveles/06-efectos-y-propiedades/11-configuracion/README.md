# 11. Sistema de archivos simulado

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 10.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `leer_limite(path: str) -> u64 needs { std.sys.Fs }`. Lee el texto y elimina espacios exteriores con trim. Acepta el decimal que reconoce std.num.parse_u64 en Blood 0.0.28: permite signo + inicial y ceros a la izquierda. No acepta signo negativo, separadores, fracciones, prefijos de base ni contenido sobrante. Si falla la lectura o la conversión (incluido overflow), devuelve 25. Cero y u64.MAX son valores válidos. Esta política de respaldo es parte del ejercicio; en una aplicación real podrías distinguir las causas del fallo.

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

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Hay dos operaciones que pueden fallar: leer y convertir el texto.

</details>

<details>
<summary>Pista 2</summary>

Recorta los espacios antes de convertir. No confundas un cero válido con un error.

</details>

<details>
<summary>Pista 3</summary>

Decide un respaldo para la lectura y otro para la conversión; usa el valor predeterminado indicado en el enunciado.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Diseña una variante que devuelva un error tipado para distinguir archivo ausente de contenido inválido; conserva la función original y sus tests.

---

[Ruta completa](../../../README.md) · [Anterior: 10](../../05-errores/10-porcentaje/README.md) · [Siguiente: 12](../12-paginacion/README.md)
