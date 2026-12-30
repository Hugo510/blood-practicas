# 09. Option

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 08.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `dividir(a: u64, b: u64) -> Option<u64>`. Devuelve None si b es cero y Some con la división entera en otro caso.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 9
```

Alternativa directa:

```powershell
blood check
blood test -k e09_ --engine vm
```

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Una división sin resultado válido debe distinguirse de una división cuyo resultado es cero.

</details>

<details>
<summary>Pista 2</summary>

Option tiene dos variantes. Comprueba el divisor antes de evaluar la división.

</details>

<details>
<summary>Pista 3</summary>

Reserva la ausencia para el divisor cero y envuelve el cociente entero en la variante con valor.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Escribe un consumidor que use match para distinguir el resultado válido del divisor cero.

---

[Ruta completa](../../../README.md) · [Anterior: 08](../../04-prestamos/08-vista/README.md) · [Siguiente: 10](../10-porcentaje/README.md)
