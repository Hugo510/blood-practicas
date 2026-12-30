# 09. Option

## Objetivo

Implementa `dividir(a: u64, b: u64) -> Option<u64>`. Devuelve None si b es cero y Some con la división entera en otro caso.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 9
```

Alternativa directa:

```powershell
blood check
blood test -k e09_ --engine vm
```

## Pista opcional

<details>
<summary>Ver una pista</summary>

Comprueba b antes de dividir. Las variantes se escriben `.None` y `.Some(valor)`.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Escribe un consumidor que use match para distinguir el resultado válido del divisor cero.
