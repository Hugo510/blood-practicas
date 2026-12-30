# 10. Fallos tipados

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 09.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `validar(n: u64) -> u64 fails { PorcentajeInvalido }`. Acepta 0..100 inclusive. Para un valor mayor, lanza PorcentajeInvalido conservando el valor recibido.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 10
```

Alternativa directa:

```powershell
blood check
blood test -k e10_ --engine vm
```

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Las fronteras válidas son cero y cien; el primer rechazo está inmediatamente después.

</details>

<details>
<summary>Pista 2</summary>

La firma ya declara el tipo del fallo. Conserva en él el valor de entrada.

</details>

<details>
<summary>Pista 3</summary>

Valida antes de devolver el valor normal. El test usa try para inspeccionar el error sin propagarlo.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Añade una función que propague este fallo mediante ? y otra que lo maneje.

---

[Ruta completa](../../../README.md) · [Anterior: 09](../09-division/README.md) · [Siguiente: 11](../../06-efectos-y-propiedades/11-configuracion/README.md)
