# 12. Pruebas generativas

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 11.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `paginas(filas: u64) -> u64` para páginas de 25 elementos. Cero filas requiere cero páginas. Dominio: de 0 a 1_000_000, ambos incluidos; fuera de ese dominio no se exige comportamiento. Además de ejemplos, los tests comprueban cobertura y ausencia de páginas sobrantes con entradas generadas.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 12
```

Alternativa directa:

```powershell
blood check
blood test -k e12_ --engine vm
```

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Separa páginas completas de elementos que todavía necesitan una página.

</details>

<details>
<summary>Pista 2</summary>

Una división entera descarta el resto. Pregúntate cuándo ese resto exige espacio adicional.

</details>

<details>
<summary>Pista 3</summary>

Comprueba simultáneamente que caben todas las filas y que quitar la última página dejaría alguna fuera.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Ejecuta más semillas: `blood test -k e12_ --engine vm --seeds 100`. Las pruebas aleatorias no son una demostración formal.

---

[Ruta completa](../../../README.md) · [Anterior: 11](../11-configuracion/README.md) · [Proyecto final](../../../docs/PROYECTO-FINAL.md)
