# Blood · de los primeros pasos a los efectos

**12 ejercicios · 6 niveles · español · Blood 0.0.28 · Windows x86-64**

Aprende leyendo un ejemplo pequeño, resolviendo un reto y comprobándolo con tests. Cada nivel tiene una introducción; cada ejercicio, tres pistas graduales. Las soluciones de los retos quedan a tu cargo.

> Blood está en pre-alpha. Este material se comprobó con 0.0.28; una versión nueva puede requerir ajustes. [Preparar el entorno](docs/INSTALACION.md).

## Tu primera sesión

```powershell
cd blood-practicas

# Conoce el siguiente reto y lee su introducción de nivel.
.\scripts\practicar.ps1 -Continuar -Accion leer

# Edita ejercicio.blood y comprueba tu avance.
.\scripts\practicar.ps1 -Continuar
```

Si todavía no has empezado, el primer reto es [Funciones y tipos](niveles/01-fundamentos/01-doble/README.md). El script muestra qué archivo editar. Ejecuta `cd blood-practicas` desde la carpeta donde clonaste el repositorio. Para una copia nueva usa `git clone https://github.com/Hugo510/blood-practicas.git`.

## El ciclo de práctica

**Lee → predice → implementa → prueba → explica → continúa.**

1. Lee la introducción del nivel y ejecuta su ejemplo comentado.
2. Lee los casos del ejercicio y observa el fallo inicial.
3. Implementa la función conservando su firma.
4. Ejecuta el selector: registra progreso solo si los tests seleccionados pasan.
5. Añade un caso propio y explica lo aprendido en [PROGRESO.md](PROGRESO.md).
6. Guarda un commit por reto y continúa con el siguiente.

**Empezar en rojo es normal:** los retos traen implementaciones provisionales. `blood check` pasa desde el inicio; `blood test` sin filtro también ejecuta ejercicios pendientes y por eso fallará hasta resolverlos.

## Ruta de aprendizaje

| Nivel | Aprende | Retos |
|---|---|---|
| [01 · Fundamentos](niveles/01-fundamentos/README.md) | Funciones, tipos y decisiones | [01 · Doble](niveles/01-fundamentos/01-doble/README.md), [02 · Máximo](niveles/01-fundamentos/02-maximo/README.md) |
| [02 · Ciclos](niveles/02-ciclos/README.md) | Rangos, acumuladores y límites | [03 · Pares](niveles/02-ciclos/03-pares/README.md), [04 · Factorial](niveles/02-ciclos/04-factorial/README.md) |
| [03 · Modelado](niveles/03-modelado/README.md) | Structs, enums y match | [05 · Subtotal](niveles/03-modelado/05-subtotal/README.md), [06 · Envío](niveles/03-modelado/06-envio/README.md) |
| [04 · Préstamos](niveles/04-prestamos/README.md) | Mutación, ownership y vistas | [07 · Retiro](niveles/04-prestamos/07-retiro/README.md), [08 · Vista](niveles/04-prestamos/08-vista/README.md) |
| [05 · Errores](niveles/05-errores/README.md) | Option y fallos tipados | [09 · División](niveles/05-errores/09-division/README.md), [10 · Porcentaje](niveles/05-errores/10-porcentaje/README.md) |
| [06 · Efectos](niveles/06-efectos-y-propiedades/README.md) | Servicios y pruebas generativas | [11 · Configuración](niveles/06-efectos-y-propiedades/11-configuracion/README.md), [12 · Paginación](niveles/06-efectos-y-propiedades/12-paginacion/README.md) |

Al terminar: [mini inventario](docs/PROYECTO-FINAL.md), un proyecto abierto para integrar lo aprendido.

## Comandos que vas a usar

```powershell
.\scripts\practicar.ps1                             # Ruta y estado local
.\scripts\practicar.ps1 -Continuar                  # Primer reto pendiente
.\scripts\practicar.ps1 -Ejercicio 7                # Elegir un reto
.\scripts\practicar.ps1 -Ejercicio 7 -Accion leer   # Leer su enunciado
.\scripts\practicar.ps1 -Ejercicio 7 -Accion pista -Pista 1
.\scripts\practicar.ps1 -Ejercicio 7 -Accion check  # Solo sintaxis y tipos
```

El motor se elige automáticamente: VM para la mayoría y native para el ejercicio 11. Puedes elegir `-Motor native` si tu entorno lo permite. [Uso del selector y progreso](docs/PRACTICA.md).

En macOS o Linux puedes practicar directamente desde la raíz, sin PowerShell:

```text
blood check
blood test -k e01_ --engine vm
blood test -k e11_ --engine native
```

Ese uso directo no registra progreso en el selector. Sustituye `e01_` por el prefijo del reto, como `e02_`. Estos comandos en macOS y Linux son una alternativa documentada, todavía no validada en esos sistemas. El selector requiere PowerShell 7; la validación ejecutada de este repositorio se hizo en Windows.

## Material de apoyo

- [Sintaxis de bolsillo](docs/SINTAXIS.md): diferencias que suelen confundir al venir de Go o Rust.
- [Diagnósticos frecuentes](docs/DIAGNOSTICOS.md): distingue instalación, compilación y aserciones.
- [Bitácora de aprendizaje](PROGRESO.md): comprensión y reflexión, aparte de los tests.
- [Referencias del diseño](docs/REFERENCIAS.md): Rustlings, Go by Example y Exercism.
- [Cómo aportar ejercicios](CONTRIBUTING.md): objetivos, límites y criterios de calidad.
- [Validación actual](docs/VALIDACION.md), [migración a 0.0.28](docs/MIGRACION-0.0.28.md), [auditoría original](docs/AUDITORIA.md) y [cambios](CHANGELOG.md).
- [Ayuda](.github/SUPPORT.md), [código de conducta](CODE_OF_CONDUCT.md) y [seguridad](SECURITY.md).

Los ejemplos de la primera sesión se conservan en `main.blood`, `ejercicios.blood` y `ejercicios_tests.blood`. `blood run` ejecuta ese saludo inicial; no selecciona un reto.

## Herramientas utilizadas

Este material se preparó con asistencia de agentes de código. Las comprobaciones ejecutadas y sus límites se documentan en la [validación](docs/VALIDACION.md) y la [auditoría](docs/AUDITORIA.md). [AGENTS.md](AGENTS.md) contiene instrucciones para esas herramientas y está escrito en inglés.

## Alcance y licencia

No requiere servicios externos ni credenciales. La ruta cubre fundamentos; no pretende cubrir todo Blood. [MIT](LICENSE). Material educativo independiente, sin afiliación con Anomaly ni con los proyectos de referencia.

[Blood](https://blood-lang.org/) · [Guías 0.0.28](https://github.com/anomalyco/blood/tree/v0.0.28/docs/guide)
