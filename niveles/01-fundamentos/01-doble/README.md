# 01. Funciones y tipos

## Objetivo

Implementa `doble(n: u64) -> u64`. Devuelve el doble de n. Dominio: 0..1_000_000.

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

## Pista opcional

<details>
<summary>Ver una pista</summary>

La última expresión de una función es su resultado. No necesitas `return`.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Añade un test con un valor que no aparezca en los casos iniciales.
