# 04. Casos límite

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

## Pista opcional

<details>
<summary>Ver una pista</summary>

El acumulador de un producto empieza en 1. Puedes usar `while` o `1..=n`.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Investiga por qué se limita el dominio cuando se trabaja con u64.
