# 03. Acumuladores y rangos

## Objetivo

Implementa `sumar_pares(n: u64) -> u64`. Suma los pares de `0..n`, sin incluir n. Dominio: 0..10_000.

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

## Pista opcional

<details>
<summary>Ver una pista</summary>

Usa un acumulador, `for` y el operador `%`. El límite superior del rango es exclusivo.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Agrega casos consecutivos, por ejemplo n=7 y n=8. Explica por qué pueden coincidir.
