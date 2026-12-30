# Referencias del diseño educativo

Este repositorio toma ideas de organización y experiencia de práctica. Los enunciados, ejemplos Blood y herramientas son propios; no son una traducción de los ejercicios de estos proyectos.

| Referencia | Idea observada | Adaptación aquí |
|---|---|---|
| [Rustlings](https://github.com/rust-lang/rustlings), [uso](https://rustlings.rust-lang.org/usage/) | Ejercicios breves por temas, recursos previos, pistas y seguimiento. | Introducción por nivel, selector, Continuar y estado local. |
| [Go by Example](https://gobyexample.com/), [funciones](https://gobyexample.com/functions) | Código pequeño acompañado por explicaciones y resultados observables. | Un conceptos.blood comentado por nivel, con tests ejecutables. |
| [Exercism Rust](https://github.com/exercism/rust), [guía de contribución](https://github.com/exercism/rust/blob/main/docs/CONTRIBUTING.md) | Tareas con requisitos claros y casos de prueba de dificultad creciente. | Objetivos, preparación, pistas graduales y criterios de terminación por reto. |

## Decisiones de alcance

- Se mantienen 12 retos: primero se mejora cómo se aprenden y comprueban.
- Los ejemplos de conceptos tienen soluciones; los retos continúan sin resolver.
- El progreso se guarda localmente y se revalida al cambiar el código relevante.
- La herramienta se ejecuta bajo demanda. No implementa el modo watch ni la interfaz interactiva de Rustlings.
- No hay cuentas, servidor, telemetría ni CI para usar la ruta.
- Este material acompaña la [documentación oficial de Blood 0.0.28](https://github.com/anomalyco/blood/tree/v0.0.28/docs/guide); no la sustituye.

Consulta de referencias: 30 de diciembre de 2026. Material independiente, sin afiliación con esos proyectos.
