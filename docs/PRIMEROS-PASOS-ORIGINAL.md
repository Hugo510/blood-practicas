# Prácticas de Blood

> Documento histórico de la primera sesión, anterior a la ruta de 12 retos. Para empezar con el repositorio actual, sigue el [README principal](../README.md). Las referencias a cinco pruebas describen el estado inicial.

Proyecto para aprender con Blood 0.0.26 en Windows.

## Empezar

Abre una terminal nueva de PowerShell para cargar el PATH actualizado:

```powershell
cd blood-practicas
blood --version
blood check
blood test
blood run
```

Si una terminal que ya estaba abierta no reconoce Blood, actualiza solo esa sesión:

```powershell
$env:Path = "$env:LOCALAPPDATA\Programs\Blood\bin;${env:ProgramFiles}\LLVM\bin;" + $env:Path
```

## Archivos

- `main.blood`: programa inicial y prueba del saludo.
- `ejercicios.blood`: suma, préstamo mutable y dependencia de un reloj.
- `ejercicios_tests.blood`: cuatro pruebas para los ejercicios.
- `package.blood`: nombre, versión y punto de entrada del proyecto.

## Primera práctica

1. Ejecuta `blood test` para ver las cinco pruebas iniciales.
2. Añade `sumar_pares(n: u64) -> u64` en `ejercicios.blood`.
3. Recorre `0..n` y suma solamente los valores cuyo resto al dividir por 2 sea 0.
4. Añade pruebas para n=0 (resultado 0), n=6 (resultado 6) y n=10 (resultado 20).
5. Ejecuta `blood check` y `blood test`.

## Segunda práctica

Quita temporalmente `mut` de la llamada `incrementar(mut contador)`, ejecuta `blood check` y lee el diagnóstico. Después restaura el código.

## Documentación incluida con el compilador

```powershell
blood guide
blood guide language
blood guide ownership
blood guide effects
blood guide testing
blood guide std
```

## Pruebas y compilación nativa

```powershell
blood test --engine vm
blood test --engine native
blood build blood_practicas.main -o blood-practicas.exe
.\blood-practicas.exe
```

Windows es experimental en Blood 0.x. Conserva tus ejercicios pequeños; las actualizaciones pueden cambiar sintaxis y APIs.
