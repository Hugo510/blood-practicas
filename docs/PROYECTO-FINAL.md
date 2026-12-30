# Proyecto final: mini inventario

Comienza después de completar los 12 ejercicios. Este reto es abierto: diseña tus tipos, funciones y tests. Implementa un incremento por vez en el namespace `blood_practicas.inventario`.

## 1. Dominio en memoria

Representa productos con id, nombre, precio en centavos y existencias. Almacénalos en un Vec o Map. Permite alta, consulta y cálculo de valor total. Rechaza ids duplicados. Prueba inventario vacío, un producto y varios productos.

## 2. Operaciones y errores

Implementa entrada y salida de existencias con préstamos mutables. Modela producto inexistente y existencias insuficientes con fallos tipados. Una operación rechazada debe dejar el inventario intacto. Define límites y comprueba overflow antes de operar.

## 3. Persistencia

Guarda y recupera un formato sencillo que tú documentes. Declara el sistema de archivos en needs. Prueba con MemFs la ida y vuelta, archivo ausente y contenido inválido antes de usar disco real. No uses archivos fuera de una carpeta de pruebas.

## 4. Interfaz opcional

Añade una CLI local con altas, consultas y movimientos. Separa la lógica del programa de entrada/salida. Los tests del dominio deben funcionar sin la terminal.

## 5. Propiedades

Genera secuencias pequeñas de entradas y salidas. Comprueba que una entrada y una salida válidas por la misma cantidad restauran las existencias, y que un movimiento rechazado conserva todo el estado.

## Entrega

- Documenta el formato, límites y comandos.
- Incluye tests de éxito y de rechazo.
- Explica qué prestas, qué mueves y qué servicios necesita cada operación.
- No uses red ni credenciales: el objetivo es integrar lo aprendido con un programa local.
