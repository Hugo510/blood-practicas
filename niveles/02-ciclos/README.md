# Nivel 02: Rangos, estado y límites

**Preparación:** Ejercicios 01 y 02.

## Lo que vas a aprender

Seguir el estado de un acumulador; reconocer rangos exclusivos; elegir el caso inicial correcto.

## Primero observa un ejemplo

Abre [conceptos.blood](conceptos.blood): contiene código comentado y tests que ya pasan. Léelo, predice el resultado y ejecútalo desde la raíz:

```powershell
blood test -k concepto_n02_ --engine vm
```

Los ejemplos ilustran otro problema y no sustituyen la implementación de los retos.

## Errores frecuentes

Suponer que `0..n` incluye n, iniciar cualquier acumulador en cero o ignorar los límites de u64.

## Practica

- [03. Acumuladores y rangos](03-pares/README.md)
- [04. Casos límite](04-factorial/README.md)

## Antes de avanzar

¿Cuántas veces entra un ciclo vacío? ¿Por qué un producto y una suma no comparten valor inicial?

Explica las respuestas en tu bitácora y agrega un caso a tus tests. La verificación automática comprueba tests, no comprensión.

[Volver a la ruta](../../README.md) · [Guía de sintaxis](../../docs/SINTAXIS.md)
