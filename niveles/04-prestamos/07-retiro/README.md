# 07. Préstamo mutable

## Objetivo

Implementa `retirar(mut saldo: u64, monto: u64) -> bool`. Si alcanza, resta monto y devuelve true; si no, deja saldo intacto y devuelve false. Retirar cero es válido.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 7
```

Alternativa directa:

```powershell
blood check
blood test -k e07_ --engine vm
```

## Pista opcional

<details>
<summary>Ver una pista</summary>

Comprueba el saldo antes de restar: u64 no representa números negativos. Repite `mut` al llamar.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Quita temporalmente mut de una llamada y lee el error. Restáuralo antes de continuar.
