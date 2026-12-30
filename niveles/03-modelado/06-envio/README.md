# 06. Enums y match

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 05.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `costo_envio(tipo: Envio) -> u64`. Normal cuesta 5000 centavos, Express 10000 y Recoger 0. El dominio son las tres variantes del enum: no hay una cuarta variante inválida que debas fabricar.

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

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

Cada variante representa un caso permitido, no un string libre.

</details>

<details>
<summary>Pista 2</summary>

match puede devolver un valor. Debe cubrir las tres alternativas del enum.

</details>

<details>
<summary>Pista 3</summary>

Asocia cada variante con la tarifa que aparece en el enunciado; evita un caso comodín que esconda variantes nuevas.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Añade una variante nueva y observa qué pasa si olvidas actualizar el match.

---

[Ruta completa](../../../README.md) · [Anterior: 05](../05-subtotal/README.md) · [Siguiente: 07](../../04-prestamos/07-retiro/README.md)
