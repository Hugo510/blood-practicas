# Sintaxis de bolsillo · Blood 0.0.26

Estos fragmentos son notación de referencia; abre los ejemplos `conceptos.blood` para código completo y ejecutable.

| Quiero expresar | Blood | Atención |
|---|---|---|
| Variable local | `let n: u64 = 0` | Puede cambiar: no escribas let mut. |
| Función | `fn f(n: u64) -> bool { n == 0 }` | La última expresión produce el resultado. |
| Comparar | `a == b` | `=` asigna. |
| Recorrer | `for i in 0..n { ... }` | No incluye n; `0..=n` sí. |
| Modificar un argumento | `fn f(mut n: u64) { ... }` | La llamada es `f(mut n)`. |
| Transferir ownership | `f(move texto)` | No reutilices el dueño transferido. |
| Prestar un resultado | `-> view str` | La fuente debe seguir viva. |
| Ausencia | `.None`, `.Some(valor)` | Usa el punto cuando el tipo se conoce. |
| Alternativas | `match valor { ... }` | Debe cubrir las variantes. |
| Servicio requerido | `needs { std.sys.Clock }` | La dependencia aparece en la firma. |
| Fallo posible | `fails { MiError }` | `?` propaga; `try` permite inspeccionar. |
| Nombre cualificado | `std.sys.Clock` | Usa puntos, no `::`. |
| Conversión | `n.to_u64()` | No uses `as`. |
| Texto | `"Hola, $nombre"` | Expresiones largas: `"${objeto.campo}"`. |

No se usan puntos y coma. `str.len()` cuenta bytes, no caracteres visibles. No clones automáticamente para silenciar un problema de préstamos: identifica primero quién posee el dato.

Consulta `blood guide language`, `blood guide ownership` y `blood guide effects`, o las [guías de la versión](https://github.com/anomalyco/blood/tree/v0.0.26/docs/guide).
