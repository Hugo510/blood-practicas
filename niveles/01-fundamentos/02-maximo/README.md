# 02. Condicionales

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 01.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `maximo(a: u64, b: u64, c: u64) -> u64`. Devuelve el mayor; acepta empates. Los tres argumentos pueden tomar cualquier valor de u64, incluido cero y u64.MAX.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 2
```

Alternativa directa:

```powershell
blood check
blood test -k e02_ --engine vm
```

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

El mayor puede estar en cualquiera de las tres posiciones, y puede haber empates.

</details>

<details>
<summary>Pista 2</summary>

Conserva el mejor candidato visto hasta el momento y compáralo con los otros.

</details>

<details>
<summary>Pista 3</summary>

Empieza con uno de los argumentos, revisa los otros dos y devuelve el candidato final.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Prueba que cambiar el orden de los argumentos no cambie el resultado.

---

[Ruta completa](../../../README.md) · [Anterior: 01](../01-doble/README.md) · [Siguiente: 03](../../02-ciclos/03-pares/README.md)
