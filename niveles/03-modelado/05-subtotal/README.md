# 05. Estructuras

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 04.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `subtotal(linea: Linea) -> u64`. Precio y resultado están en centavos, sin flotantes. Dominio: cada campo entre 0 y 1_000_000.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 5
```

Alternativa directa:

```powershell
blood check
blood test -k e05_ --engine vm
```

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Precio y cantidad son datos diferentes del mismo objeto.

</details>

<details>
<summary>Pista 2</summary>

Lee los campos con punto. Mantén la unidad monetaria en centavos durante el cálculo.

</details>

<details>
<summary>Pista 3</summary>

Piensa cuánto cuesta una unidad y cómo cambia ese importe cuando compras varias.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Añade un descuento entero y documenta cómo redondeas los centavos.

---

[Ruta completa](../../../README.md) · [Anterior: 04](../../02-ciclos/04-factorial/README.md) · [Siguiente: 06](../06-envio/README.md)
