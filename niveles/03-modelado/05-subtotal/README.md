# 05. Estructuras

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

## Pista opcional

<details>
<summary>Ver una pista</summary>

Lee los campos con `linea.precio` y `linea.cantidad`. El parámetro se presta para lectura.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Añade un descuento entero y documenta cómo redondeas los centavos.
