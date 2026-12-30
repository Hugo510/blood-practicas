# Auditoría del material y las herramientas

> Auditoría histórica ejecutada con 0.0.26. La versión actual del curso es 0.0.28; consulta su [migración y revalidación](MIGRACION-0.0.28.md). Los datos de esta auditoría original se conservan como registro.

Revisión de los 12 ejercicios sobre la base `a2b97f7`, con las correcciones descritas aquí. Entorno ejecutado: Windows x86-64, PowerShell 7.7, Blood 0.0.26 y LLVM 23.1.7. La versión del compilador queda fijada en package.blood.

## Hallazgos corregidos

- Los dominios de 01, 03 y 12 se escribían como rangos exclusivos aunque los tests incluían el extremo. Ahora se declaran ambos límites incluidos.
- Las extensiones de 03 y 11 repetían casos añadidos a los tests; ahora proponen trabajo nuevo.
- En 11 no se especificaba qué formato decimal aceptaba el parser. Se comprobó y documentó signo +, ceros iniciales, espacios exteriores, negativos, contenido sobrante y overflow.
- Faltaban fronteras útiles de u64, saldo cero y textos construidos dinámicamente. Se añadieron tests sin quitar los anteriores.
- La huella del selector usaba HashData y ToHexString, APIs posteriores al runtime de PowerShell 7.0. Se sustituyeron por SHA256.Create/ComputeHash y BitConverter. La compatibilidad de APIs no equivale a haber ejecutado todas las versiones de PowerShell: se probó 7.7.
- Se fija la gestión de códigos de salida nativos dentro del script, para que la preferencia del usuario no convierta una aserción esperada en una excepción sin manejar.
- Se agregaron código de conducta propio, ayuda, seguridad y plantillas de issues/PR.

## Revisión ejercicio por ejercicio

Las implementaciones correctas y variantes incorrectas se ejecutaron en una copia temporal; no se publican soluciones. Los tests del curso permanecen en el repositorio.

| Ejercicio | Contrato revisado | Verificación adicional ejecutada |
|---|---|---|
| 01 · Doble | u64, de 0 a 1,000,000 incluidos; resultado sin overflow dentro del dominio | Las 1,000,001 entradas, comparadas con la suma n+n. |
| 02 · Máximo | Tres u64 cualesquiera; posiciones y empates | 64 combinaciones con 0, 1, 42 y u64.MAX. |
| 03 · Pares | Suma en 0..n, límite exclusivo; n hasta 10,000 incluido | 304 entradas, con oráculo calculado en Python, incluidos 9,999 y 10,000. |
| 04 · Factorial | 0! = 1; n entre 0 y 20; no se exige comportamiento fuera del dominio | Los 21 valores contra math.factorial; 20! cabe en u64 y 21! no. |
| 05 · Subtotal | Centavos enteros; campos de 0 a 1,000,000 | 164 pares de campos con oráculo Python, incluidos ceros y extremos. |
| 06 · Envío | Las tres variantes del enum, sin alternativa inválida representable | Las tres tarifas; todas las alternativas cubiertas. |
| 07 · Retiro | Retorno y saldo final; rechazo sin mutación; cero permitido | 25 combinaciones de saldo/monto, incluyendo 0 y u64.MAX, más operaciones encadenadas. |
| 08 · Vista | Mayor longitud UTF-8 en bytes; empate favorece a; préstamo de entrada | 36 pares de texto, vacíos, é, emoji, empates y un texto construido en runtime. |
| 09 · División | None solo si divisor cero; división entera en todo u64 | 25 combinaciones con 0, 1, 2, 7 y u64.MAX. |
| 10 · Porcentaje | 0..100 incluidos, resto falla y conserva el valor | Los 101 válidos y cinco inválidos, incluido u64.MAX. |
| 11 · Configuración | Lectura, trim, decimal de la versión fijada y respaldo 25 ante fallo | 16 contenidos y archivo ausente; cero y u64.MAX siguen siendo válidos. |
| 12 · Paginación | Mínimo de páginas de 25; cero filas da cero páginas | Las 1,000,001 entradas contra redondeo entero superior, además de tests generativos. |

## Calidad de los tests

Se introdujo una implementación incorrecta plausible por ejercicio en la copia temporal: identidad en lugar de doble, máximo que ignora c, rango inclusivo, acumulador inicial incorrecto, suma en lugar de subtotal, tarifas intercambiadas, retiro sin modificar saldo, desempate incorrecto, Some(0) ante divisor cero, rechazo de 100, respaldo que elimina un cero válido y paginación truncada.

Las 12 variantes compilaron y las 12 fueron rechazadas por sus tests de ejercicio. Esto aporta evidencia contra esos errores concretos; no garantiza detectar cualquier implementación incorrecta.

Se comprobaron tres programas negativos de ownership: uso tras move, escape de vista de un string local y mutación con vista viva. Blood rechazó los tres con use_after_move, view_escapes y live_view. En el caso del local se declaró explícitamente `str` para comprobar ownership, en lugar de fallar antes por inferencia de tipos.

## Lint y plantillas educativas

Se ejecuta blood lint con una sola regla desactivada: unwired_export. Esta regla exige conectar exports con un ejecutable de producción; aquí los retos y ejemplos se consumen desde tests deliberadamente. La configuración conserva las demás reglas. Linea se mantiene affine de forma explícita: subtotal solo necesita un préstamo de lectura; no requiere duplicar la estructura. unused_fails y unused_needs siguen visibles como consejos en las plantillas de 10 y 11; no se eliminan firmas necesarias para resolver los retos.

## Estado profesional del repositorio

- MIT y CONTRIBUTING; canal de ayuda y plantillas para errores, propuestas y PR.
- Código de conducta propio y procedimiento de moderación proporcionado al proyecto.
- SECURITY con canal privado para vulnerabilidades de los scripts; los problemas del compilador se remiten al proyecto Blood.
- Catálogo, enlaces locales y comportamiento del selector comprobados localmente.
- Sin servicios, credenciales, binarios ni progreso personal en los archivos publicados. Sin CI añadido.

## Lo que esta revisión no certifica

- No es una auditoría independiente ni una prueba formal del compilador.
- Los dominios completos se recorrieron solo en 01, 04, 06 y 12. En los demás se usaron fronteras y muestras concretas.
- En 08 los tests comprueban valor y desempate, no asignaciones de memoria ni ausencia de copias; eso requiere revisar la implementación del alumno.
- No se ejecutó la ruta en Linux, macOS ni todas las versiones de PowerShell 7.
- Los retos siguen intencionalmente pendientes. Un blood test global rojo no es por sí mismo un defecto del repositorio.

## Referencias técnicas

- [Guías de Blood 0.0.26](https://github.com/anomalyco/blood/tree/v0.0.26/docs/guide): lenguaje, ownership, pruebas y toolchain.
- [Archivos comunitarios en GitHub](https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/adding-a-code-of-conduct-to-your-project).
- [Sintaxis de formularios de issues](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/syntax-for-issue-forms).
