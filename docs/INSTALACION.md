# Instalación y entorno

Versión de referencia: Blood 0.0.26, fijada con `toolchain: "0.0.26"` en package.blood. En Windows, Blood 0.x es experimental.

## Requisitos para Windows x86-64

- PowerShell 7.
- Blood y su biblioteca estándar de la misma versión.
- LLVM con Clang 16+ y lld-link.
- Visual Studio Build Tools con herramientas C++ x64 y SDK de Windows.

Sigue la [guía oficial de Windows de esta versión](https://github.com/anomalyco/blood/blob/v0.0.26/docs/windows-bootstrap.md). El instalador oficial comprueba SHA-256 y puede añadir Blood al PATH del usuario. Descarga e inspecciona el instalador antes de ejecutarlo.

Este repositorio se comprobó con Blood 0.0.26, LLVM 23.1.7 y Visual Studio Build Tools 2022. No actualices a ciegas si estás a mitad de un ejercicio. En Windows, el pin no descarga automáticamente otro compilador: instala manualmente la versión fijada si falta. `blood toolchain use X.Y.Z` cambia el pin; hacerlo es una migración que requiere revisar las notas y volver a validar. El selector requiere PowerShell 7; la ejecución de este repositorio se ha validado con PowerShell 7.7, no con todas sus versiones anteriores.

## Comprobar

Abre una terminal nueva:

```powershell
blood --version
cd F:proyectoslood-practicas
blood check
blood test -k greets
blood run
```

Si tu clon está en otra carpeta, ajusta `cd`. Los scripts resuelven la raíz a partir de su propia ubicación.

Si Blood no aparece en una terminal antigua, ciérrala y abre una nueva. Su instalación predeterminada está en `%LOCALAPPDATA%\Programs\Blood\bin`; comprueba el PATH de tu usuario.

## Qué significa un fallo

- `blood` no se reconoce: instalación o PATH.
- `blood check` falla: error de sintaxis, tipos o reglas de préstamos; lee archivo y línea.
- `assert` falla: el código compiló, pero no cumple un caso. Es el estado esperado de las plantillas.
- Un build nativo falla por bibliotecas o enlazador: revisa LLVM, Build Tools y el SDK.

No necesitas servicios externos, base de datos ni credenciales para los ejercicios.
