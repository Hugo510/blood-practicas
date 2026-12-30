# Nivel 06: Servicios y propiedades

**Preparación:** Ejercicios 01 al 10.

## Lo que vas a aprender

Sustituir servicios en tests y expresar invariantes con datos generados. Distinguir una muestra de una prueba exhaustiva.

## Primero observa un ejemplo

Abre [conceptos.blood](conceptos.blood): contiene código comentado y tests que ya pasan. Léelo, predice el resultado y ejecútalo desde la raíz:

```powershell
blood test -k concepto_n06_ --engine vm
```

Los ejemplos ilustran otro problema y no sustituyen la implementación de los retos.

## Errores frecuentes

Confundir MemFs con archivos reales, omitir el motor nativo del ejercicio 11 o creer que las semillas cubren todos los valores.

## Practica

- [11. Sistema de archivos simulado](11-configuracion/README.md)
- [12. Pruebas generativas](12-paginacion/README.md)

## Antes de avanzar

¿Qué hace determinista una prueba? ¿Una propiedad podría pasar con una implementación que devuelve siempre lo mismo?

Explica las respuestas en tu bitácora y agrega un caso a tus tests. La verificación automática comprueba tests, no comprensión.

[Volver a la ruta](../../README.md) · [Guía de sintaxis](../../docs/SINTAXIS.md)
