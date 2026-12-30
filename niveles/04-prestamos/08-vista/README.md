# 08. Vistas sin copias

## Objetivo

Implementa `mas_largo(a: str, b: str) -> view str`. Presta el texto con más bytes; en empate elige a. No uses clone ni construyas otro string.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 8
```

Alternativa directa:

```powershell
blood check
blood test -k e08_ --engine vm
```

## Pista opcional

<details>
<summary>Ver una pista</summary>

`str.len()` mide bytes. La vista debe proceder de uno de los parámetros, no de una variable local.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Experimenta con una vista viva y una mutación del texto original; observa el diagnóstico del compilador.
