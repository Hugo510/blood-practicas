# 10. Fallos tipados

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

## Pista opcional

<details>
<summary>Ver una pista</summary>

Usa `fail PorcentajeInvalido { valor: n }`. `try validar(n)` convierte el fallo en un Result.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Añade una función que propague este fallo mediante ? y otra que lo maneje.
