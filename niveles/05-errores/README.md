# Nivel 05: Ausencia y fallos explícitos

**Preparación:** Ejercicios 01 al 08.

## Lo que vas a aprender

Usar Option para ausencia; declarar errores con fails; distinguir un valor válido de un fallo.

## Primero observa un ejemplo

Abre [conceptos.blood](conceptos.blood): contiene código comentado y tests que ya pasan. Léelo, predice el resultado y ejecútalo desde la raíz:

```powershell
blood test -k concepto_n05_ --engine vm
```

Los ejemplos ilustran otro problema y no sustituyen la implementación de los retos.

## Errores frecuentes

Ejecutar una operación inválida antes de validar, devolver un valor ambiguo o ocultar fallos sin decidir qué significan.

## Practica

- [09. Option](09-division/README.md)
- [10. Fallos tipados](10-porcentaje/README.md)

## Antes de avanzar

¿Qué información conserva un error tipado frente a un bool? ¿Cuándo es razonable devolver None?

Explica las respuestas en tu bitácora y agrega un caso a tus tests. La verificación automática comprueba tests, no comprensión.

[Volver a la ruta](../../README.md) · [Guía de sintaxis](../../docs/SINTAXIS.md)
