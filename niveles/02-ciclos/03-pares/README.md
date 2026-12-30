# 03. Acumuladores y rangos

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 02.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `sumar_pares(n: u64) -> u64`. Suma los pares de `0..n`, sin incluir n. Dominio: de 0 a 10_000, ambos incluidos; fuera de ese dominio no se exige comportamiento.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 3
```

Alternativa directa:

```powershell
blood check
blood test -k e03_ --engine vm
```

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Distingue el límite exclusivo de los números que realmente visitas.

</details>

<details>
<summary>Pista 2</summary>

El resto al dividir entre dos te permite decidir si un número es par.

</details>

<details>
<summary>Pista 3</summary>

Recorre el rango con un acumulador; solo actualízalo cuando el número cumpla la condición.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Elige otros dos límites consecutivos y explica cuándo cambia la suma. Escribe tus predicciones antes de ejecutarlos.

---

[Ruta completa](../../../README.md) · [Anterior: 02](../../01-fundamentos/02-maximo/README.md) · [Siguiente: 04](../04-factorial/README.md)
