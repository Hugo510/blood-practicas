# 01. Funciones y tipos

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. No requiere ejercicios anteriores.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `doble(n: u64) -> u64`. Devuelve el doble de n. Dominio: de 0 a 1_000_000, ambos incluidos; fuera de ese dominio no se exige comportamiento.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 1
```

Alternativa directa:

```powershell
blood check
blood test -k e01_ --engine vm
```

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Identifica qué entra y qué tipo debe salir. Un caso con cero ayuda a comprobar tu idea.

</details>

<details>
<summary>Pista 2</summary>

Busca la operación aritmética que expresa el doble; no necesitas estado ni ciclos.

</details>

<details>
<summary>Pista 3</summary>

Calcula el resultado a partir de n y déjalo como última expresión de la función.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Añade un test con un valor que no aparezca en los casos iniciales.

---

[Ruta completa](../../../README.md) · [Siguiente: 02](../02-maximo/README.md)
