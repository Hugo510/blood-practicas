# 12. Pruebas generativas

## Objetivo

Implementa `paginas(filas: u64) -> u64` para páginas de 25 elementos. Cero filas requiere cero páginas. Dominio: 0..1_000_000. Además de ejemplos, los tests comprueban cobertura y ausencia de páginas sobrantes con entradas generadas.

## Trabajo

Edita `ejercicio.blood`. Conserva la firma y el namespace. `ejercicio_tests.blood` contiene los criterios mínimos; puedes agregar casos, pero no eliminar los existentes para hacer pasar el ejercicio.

La implementación inicial es un resultado provisional: compila, pero no satisface todos los tests. Es normal comenzar en rojo.

Desde la raíz del repositorio:

```powershell
.\scripts\practicar.ps1 -Ejercicio 12
```

Alternativa directa:

```powershell
blood check
blood test -k e12_ --engine vm
```

## Pista opcional

<details>
<summary>Ver una pista</summary>

Usa división y resto. No uses floats. Lee las dos desigualdades del test antes de implementar.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Ejecuta más semillas: `blood test -k e12_ --engine vm --seeds 100`. Las pruebas aleatorias no son una demostración formal.
