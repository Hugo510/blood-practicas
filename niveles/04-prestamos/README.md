# Nivel 04: Lectura, mutación y ownership

**Preparación:** Ejercicios 01 al 06.

## Lo que vas a aprender

Distinguir préstamo de lectura, préstamo mutable y transferencia; reconocer la duración de una vista.

## Primero observa un ejemplo

Abre [conceptos.blood](conceptos.blood): contiene código comentado y tests que ya pasan. Léelo, predice el resultado y ejecútalo desde la raíz:

```powershell
blood test -k concepto_n04_ --engine vm
```

Los ejemplos ilustran otro problema y no sustituyen la implementación de los retos.

## Errores frecuentes

Mover un valor y volver a usarlo, modificar una fuente con una vista todavía viva o clonar para evitar pensar en los préstamos.

## Practica

- [07. Préstamo mutable](07-retiro/README.md)
- [08. Vistas sin copias](08-vista/README.md)

## Antes de avanzar

¿Quién conserva el ownership al devolver una vista? ¿Por qué mut aparece también en la llamada?

Explica las respuestas en tu bitácora y agrega un caso a tus tests. La verificación automática comprueba tests, no comprensión.

[Volver a la ruta](../../README.md) · [Guía de sintaxis](../../docs/SINTAXIS.md)
