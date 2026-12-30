# 08. Vistas sin copias

## Antes de empezar

Lee la [introducción del nivel](../README.md) y su ejemplo comentado. Recomendado: completar el ejercicio 07.

El ejemplo enseña el concepto con otro problema; tu reto sigue en `ejercicio.blood`.

## Objetivo

Implementa `mas_largo(a: str, b: str) -> view str`. Presta el texto con más bytes; en empate elige a. No uses clone ni construyas otro string. Los tests verifican valor y desempate; la ausencia de copias requiere revisar la implementación, no se mide automáticamente.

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

## Pistas graduales

Intenta resolverlo antes de abrirlas. Puedes pedirlas desde la terminal con `-Accion pista -Pista 1`, `2` o `3`.

<details>
<summary>Pista 1</summary>

La vista debe referirse a uno de los textos que recibiste.

</details>

<details>
<summary>Pista 2</summary>

Compara sus longitudes en bytes; el empate favorece al primer argumento.

</details>

<details>
<summary>Pista 3</summary>

Devuelve uno de los parámetros, no una copia. No necesitas fabricar un string dentro de la función.

</details>

## Terminado cuando

- Pasan todos los tests de este ejercicio.
- Agregaste al menos un caso adicional.
- Puedes explicar tu implementación y sus casos límite.
- Marcaste el ejercicio en [PROGRESO.md](../../../PROGRESO.md).

## Extensión opcional

Experimenta con una vista viva y una mutación del texto original; observa el diagnóstico del compilador.

---

[Ruta completa](../../../README.md) · [Anterior: 07](../07-retiro/README.md) · [Siguiente: 09](../../05-errores/09-division/README.md)
