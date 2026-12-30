# 06. Enums y match

## Objetivo

Implementa `costo_envio(tipo: Envio) -> u64`. Normal cuesta 5000 centavos, Express 10000 y Recoger 0.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 6
```

Alternativa directa:

```powershell
blood check
blood test -k e06_ --engine vm
```

## Pista opcional

<details>
<summary>Ver una pista</summary>

Usa `match` y cubre las tres variantes. En contexto se escriben `.Normal`, `.Express` y `.Recoger`.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Añade una variante nueva y observa qué pasa si olvidas actualizar el match.
