# 07. Préstamo mutable

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 06.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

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

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Un retiro rechazado no debe cambiar el saldo.

</details>

<details>
<summary>Pista 2</summary>

Verifica que puedas restar antes de hacer la resta: u64 no admite negativos.

</details>

<details>
<summary>Pista 3</summary>

Separa rechazo y éxito. En el éxito modifica el argumento mediante el préstamo mutable y comunica el resultado.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Quita temporalmente mut de una llamada y lee el error. Restáuralo antes de continuar.

---

[Ruta completa](../../../README.md) · [Anterior: 06](../../03-modelado/06-envio/README.md) · [Siguiente: 08](../08-vista/README.md)
