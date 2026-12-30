# 04. Casos límite

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 03.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `factorial(n: u64) -> u64` con un ciclo. Dominio: 0..20 inclusive; fuera de ese rango no se exige comportamiento. Recuerda que 0! = 1.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 4
```

Alternativa directa:

```powershell
blood check
blood test -k e04_ --engine vm
```

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Comprueba primero qué debe ocurrir si no hay ningún factor que multiplicar.

</details>

<details>
<summary>Pista 2</summary>

El elemento neutro de un producto es diferente al de una suma.

</details>

<details>
<summary>Pista 3</summary>

Multiplica sucesivamente los enteros desde el primero hasta n; conserva el resultado inicial cuando n sea cero.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Investiga por qué se limita el dominio cuando se trabaja con u64.

---

[Ruta completa](../../../README.md) · [Anterior: 03](../03-pares/README.md) · [Siguiente: 05](../../03-modelado/05-subtotal/README.md)
