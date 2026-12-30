# 02. Condicionales

## Objetivo

Implementa `maximo(a: u64, b: u64, c: u64) -> u64`. Devuelve el mayor; acepta empates.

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

## Pista opcional

<details>
<summary>Ver una pista</summary>

`if` puede producir un valor. También puedes actualizar una variable declarada con `let`.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Prueba que cambiar el orden de los argumentos no cambie el resultado.
