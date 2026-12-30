#Requires -Version 7.0
# Integration checks for the selector. A fake compiler runs only inside a temporary repository.
$ErrorActionPreference = 'Stop'
$tempBase = [IO.Path]::GetFullPath([IO.Path]::GetTempPath())
$fixture = Join-Path $tempBase ('blood-tools-test-' + [guid]::NewGuid().ToString('N'))
$guardadas = @{}
foreach ($nombre in @('Path', 'BLOOD_FAKE_SCENARIO', 'BLOOD_FAKE_VERSION', 'BLOOD_FAKE_LOG', 'BLOOD_FAKE_MUTATE_TARGET')) {
    $guardadas[$nombre] = [Environment]::GetEnvironmentVariable($nombre, 'Process')
}
$script:comprobaciones = 0

function Assert-That([bool]$Condicion, [string]$Mensaje) {
    if (-not $Condicion) { throw $Mensaje }
    $script:comprobaciones++
    Write-Host "ok: $Mensaje"
}

function Invoke-Selector([string[]]$Argumentos, [string]$Escenario = 'pass', [switch]$ErroresNativos) {
    $env:BLOOD_FAKE_SCENARIO = $Escenario
    $entrada = if ($ErroresNativos) { 'scripts/con-preferencia.ps1' } else { 'scripts/practicar.ps1' }
    $salida = @(& pwsh -NoProfile -File (Join-Path $fixture $entrada) @Argumentos 2>&1)
    return @{ Codigo = $LASTEXITCODE; Texto = $salida -join "`n" }
}

function Get-Guardados {
    $p = Join-Path $fixture '.practica/progreso.json'
    if (-not (Test-Path -LiteralPath $p)) { return @{} }
    return (Get-Content -LiteralPath $p -Raw | ConvertFrom-Json -AsHashtable).Ejercicios
}

try {
    $realRepo = Split-Path -Parent $PSScriptRoot
    $manifiesto = Get-Content -LiteralPath (Join-Path $realRepo 'package.blood') -Raw
    $pin = [regex]::Match($manifiesto, 'toolchain:\s*"(?<version>\d+\.\d+\.\d+)"')
    if (-not $pin.Success) { throw 'Falta un pin válido de toolchain en package.blood.' }
    $versionCurso = $pin.Groups['version'].Value
    $partes = $versionCurso.Split('.')
    $partes[2] = ([int]$partes[2] + 1).ToString()
    $versionDistinta = $partes -join '.'
    $realCatalogo = @(Get-Content -LiteralPath (Join-Path $PSScriptRoot 'ejercicios.json') -Raw | ConvertFrom-Json)
    $ids = @($realCatalogo | ForEach-Object Id)
    if ($ids.Count -eq 0 -or @($ids | Sort-Object -Unique).Count -ne $ids.Count) {
        throw 'El catálogo está vacío o tiene ids repetidos.'
    }
    foreach ($item in $realCatalogo) {
        if (@($item.Pistas).Count -ne 3) { throw "Faltan pistas en $($item.Id)." }
        foreach ($relativo in @($item.Concepto, ($item.Carpeta + '/README.md'), ($item.Carpeta + '/ejercicio.blood'), ($item.Carpeta + '/ejercicio_tests.blood'))) {
            if (-not (Test-Path -LiteralPath (Join-Path $realRepo $relativo) -PathType Leaf)) {
                throw "Falta el archivo $relativo."
            }
        }
        foreach ($anterior in @($item.Prerequisitos)) {
            if ($anterior -notin $ids -or [int]$anterior -ge [int]$item.Id) { throw "Prerrequisito inválido en $($item.Id)." }
        }
        $tests = Get-Content -LiteralPath (Join-Path $realRepo ($item.Carpeta + '/ejercicio_tests.blood')) -Raw
        if ($tests -notmatch ('test "e' + $item.Id + '_')) { throw "Prefijo de tests inválido en $($item.Id)." }
    }
    Assert-That $true 'El catálogo enlaza ejercicios, conceptos, pistas y prerrequisitos válidos'
    foreach ($doc in Get-ChildItem -LiteralPath $realRepo -Filter '*.md' -Recurse -File) {
        if ($doc.FullName -match '[\\/]\.git[\\/]') { continue }
        $texto = Get-Content -LiteralPath $doc.FullName -Raw
        $control = [regex]::Match($texto, '[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]')
        if ($control.Success) {
            $codigo = 'U+{0:X4}' -f [int][char]$control.Value
            throw "Carácter de control $codigo en $($doc.FullName)."
        }
        if ($texto -match '(?<![A-Za-z])[A-Za-z]:[\\/](?:Users|proyectos)[\\/]') {
            throw "Ruta personal absoluta en $($doc.FullName); usa rutas relativas o variables del entorno."
        }
        foreach ($link in [regex]::Matches($texto, '\[[^\]]+\]\(([^\s\)]+)\)')) {
            $destino = $link.Groups[1].Value
            if ($destino -match '^(https?://|#|mailto:)') { continue }
            $destino = [Uri]::UnescapeDataString(($destino -split '#')[0])
            $absoluto = [IO.Path]::GetFullPath((Join-Path $doc.DirectoryName $destino))
            if (-not (Test-Path -LiteralPath $absoluto)) { throw "Enlace roto en $($doc.FullName): $destino" }
        }
    }
    Assert-That $true 'Los enlaces locales de la documentación tienen destino'
    Assert-That $true 'La documentación no contiene caracteres de control inesperados'
    Assert-That $true 'Los ejemplos no dependen de rutas personales absolutas'
    [void](New-Item -ItemType Directory -Path (Join-Path $fixture 'scripts') -Force)
    [void](New-Item -ItemType Directory -Path (Join-Path $fixture 'bin') -Force)
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'practicar.ps1') -Destination (Join-Path $fixture 'scripts/practicar.ps1')
    @'
$PSNativeCommandUseErrorActionPreference = $true
& (Join-Path $PSScriptRoot 'practicar.ps1') @args
exit $LASTEXITCODE
'@ | Set-Content -LiteralPath (Join-Path $fixture 'scripts/con-preferencia.ps1')
    $catalogo = foreach ($id in @('01', '02', '11')) {
        $carpeta = 'niveles/01-test/' + $id
        $dir = Join-Path $fixture $carpeta
        [void](New-Item -ItemType Directory -Path $dir -Force)
        'namespace fixture' | Set-Content -LiteralPath (Join-Path $dir 'ejercicio.blood')
        '// tests de la copia temporal' | Set-Content -LiteralPath (Join-Path $dir 'ejercicio_tests.blood')
        "Enunciado de prueba $id" | Set-Content -LiteralPath (Join-Path $dir 'README.md')
        [pscustomobject]@{
            Id = $id; Nivel = '01'; Titulo = "Prueba $id"; Carpeta = $carpeta
            Motor = if ($id -eq '11') { 'native' } else { 'vm' }
            Concepto = 'niveles/01-test/README.md'; Prerequisitos = @(); Pistas = @('primera', 'segunda', 'tercera')
        }
    }
    'Conceptos' | Set-Content -LiteralPath (Join-Path $fixture 'niveles/01-test/README.md')
    'Package { name: "fixture" }' | Set-Content -LiteralPath (Join-Path $fixture 'package.blood')
    $catalogo | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath (Join-Path $fixture 'scripts/ejercicios.json')
    @'
if ($args[0] -eq '--version') {
    Write-Output "blood $env:BLOOD_FAKE_VERSION (test double)"
    exit 0
}
Add-Content -LiteralPath $env:BLOOD_FAKE_LOG -Value ($args -join ' ')
if ($args[0] -eq 'check') {
    if ($env:BLOOD_FAKE_SCENARIO -eq 'checkfail') { Write-Output 'compile error'; exit 1 }
    Write-Output 'ok: check'
    exit 0
}
switch ($env:BLOOD_FAKE_SCENARIO) {
    'fail' { Write-Output 'listed=0 picked=1 executed=1 passed=0 failed=1 skipped=0 refused=0'; exit 1 }
    'empty' { Write-Output 'ok listed=0 picked=0 executed=0 passed=0 failed=0 skipped=0 refused=0'; exit 0 }
    'skip' { Write-Output 'ok listed=0 picked=1 executed=0 passed=0 failed=0 skipped=1 refused=0'; exit 0 }
    'refused' { Write-Output 'ok listed=0 picked=1 executed=0 passed=0 failed=0 skipped=0 refused=1'; exit 0 }
    'missing' { Write-Output 'ok'; exit 0 }
    'cached' { Write-Output 'ok listed=0 picked=1 executed=0 passed=1 failed=0 skipped=0 refused=0 cached=1'; exit 0 }
    'changed' { Add-Content -LiteralPath $env:BLOOD_FAKE_MUTATE_TARGET -Value '// changed while testing' }
}
Write-Output 'ok listed=0 picked=1 executed=1 passed=1 failed=0 skipped=0 refused=0'
exit 0
'@ | Set-Content -LiteralPath (Join-Path $fixture 'bin/fake-blood.ps1')
    "@echo off`r`npwsh -NoProfile -File `"%~dp0fake-blood.ps1`" %*`r`n" | Set-Content -LiteralPath (Join-Path $fixture 'bin/blood.cmd')
    $env:Path = (Join-Path $fixture 'bin') + ';' + $env:Path
    $env:BLOOD_FAKE_VERSION = $versionCurso
    $env:BLOOD_FAKE_LOG = Join-Path $fixture 'compiler.log'
    $env:BLOOD_FAKE_MUTATE_TARGET = Join-Path $fixture 'niveles/01-test/01/ejercicio.blood'

    $r = Invoke-Selector @()
    Assert-That ($r.Codigo -eq 0 -and $r.Texto -match '0/3') 'Lista ejercicios sin registrar progreso'
    $r = Invoke-Selector @('-Ejercicio', '1', '-Accion', 'pista', '-Pista', '2')
    Assert-That ($r.Codigo -eq 0 -and $r.Texto -match 'Pista 2/3: segunda') 'Muestra solo la pista solicitada'
    $r = Invoke-Selector @('-Ejercicio', '1', '-Accion', 'check')
    Assert-That ($r.Codigo -eq 0 -and (Get-Guardados).Count -eq 0) 'Check no registra un ejercicio aprobado'
    $r = Invoke-Selector @('-Ejercicio', '1') 'fail'
    Assert-That ($r.Codigo -ne 0 -and (Get-Guardados).Count -eq 0) 'Un test fallido permanece pendiente'
    $r = Invoke-Selector @('-Ejercicio', '1')
    Assert-That ($r.Codigo -eq 0 -and (Get-Guardados).Contains('01')) 'Registra un resumen con tests aprobados'
    $r = Invoke-Selector @('-Continuar', '-Accion', 'leer')
    Assert-That ($r.Codigo -eq 0 -and $r.Texto -match 'Enunciado de prueba 02') 'Continuar salta al siguiente pendiente'
    $r = Invoke-Selector @('-Ejercicio', '2') 'cached'
    Assert-That ($r.Codigo -eq 0 -and (Get-Guardados).Contains('02')) 'Acepta tests aprobados reutilizados por Blood'
    Add-Content -LiteralPath (Join-Path $fixture 'niveles/01-test/02/ejercicio.blood') -Value '// change'
    $r = Invoke-Selector @('-Continuar', '-Accion', 'leer')
    Assert-That ($r.Codigo -eq 0 -and $r.Texto -match 'Enunciado de prueba 02') 'Cambiar otro ejercicio no invalida el primero'
    Add-Content -LiteralPath (Join-Path $fixture 'niveles/01-test/01/ejercicio_tests.blood') -Value '// new case'
    $r = Invoke-Selector @('-Continuar', '-Accion', 'leer')
    Assert-That ($r.Codigo -eq 0 -and $r.Texto -match 'Enunciado de prueba 01') 'Cambiar sus tests exige revalidar'
    $null = Invoke-Selector @('-Ejercicio', '1')
    $env:BLOOD_FAKE_VERSION = $versionDistinta
    $r = Invoke-Selector @('-Continuar', '-Accion', 'leer')
    Assert-That ($r.Codigo -eq 0 -and $r.Texto -match 'Enunciado de prueba 01') 'Cambiar el compilador exige revalidar'
    $env:BLOOD_FAKE_VERSION = $versionCurso
    foreach ($escenario in @('empty', 'skip', 'refused', 'missing', 'changed', 'checkfail')) {
        $r = Invoke-Selector @('-Ejercicio', '1') $escenario
        Assert-That ($r.Codigo -ne 0 -and -not (Get-Guardados).Contains('01')) "No registra un falso éxito: $escenario"
    }
    $r = Invoke-Selector @('-Ejercicio', '11')
    $log = Get-Content -LiteralPath $env:BLOOD_FAKE_LOG -Raw
    Assert-That ($r.Codigo -eq 0 -and $log -match 'test -k e11_ --engine native') 'Elige motor native para el ejercicio 11'
    $r = Invoke-Selector @('-Ejercicio', '999')
    Assert-That ($r.Codigo -ne 0 -and $r.Texto -match 'No existe') 'Rechaza ids que no están en el catálogo'
    $r = Invoke-Selector @('-Continuar', '-Ejercicio', '1')
    Assert-That ($r.Codigo -ne 0 -and $r.Texto -match 'no ambos') 'Rechaza selecciones incompatibles'
    $r = Invoke-Selector -Argumentos @('-Ejercicio', '1') -Escenario 'fail' -ErroresNativos
    Assert-That ($r.Codigo -ne 0 -and $r.Texto -match 'Todavía pendiente' -and -not (Get-Guardados).Contains('01')) 'Maneja fallos aunque el usuario active errores nativos'
    $r = Invoke-Selector -Argumentos @('-Ejercicio', '1') -ErroresNativos
    Assert-That ($r.Codigo -eq 0 -and (Get-Guardados).Contains('01')) 'Registra éxito con la preferencia nativa activada'
    '{ invalid json' | Set-Content -LiteralPath (Join-Path $fixture '.practica/progreso.json')
    $r = Invoke-Selector @('-Continuar', '-Accion', 'leer')
    Assert-That ($r.Codigo -eq 0 -and $r.Texto -match 'Enunciado de prueba 01' -and $r.Texto -match 'No se pudo leer') 'Un progreso dañado se trata como pendiente con aviso'
    foreach ($id in @('1', '2', '11')) {
        $r = Invoke-Selector @('-Ejercicio', $id)
        if ($r.Codigo -ne 0) { throw $r.Texto }
    }
    $r = Invoke-Selector @('-Continuar')
    Assert-That ($r.Codigo -eq 0 -and $r.Texto -match 'Todos los ejercicios') 'Al terminar la ruta dirige al proyecto final'
    Write-Host "Correcto: $script:comprobaciones comprobaciones de integración. No se modificó tu progreso real."
} finally {
    foreach ($nombre in $guardadas.Keys) {
        [Environment]::SetEnvironmentVariable($nombre, $guardadas[$nombre], 'Process')
    }
    # Delete only the exact temporary directory created above, after checking the absolute target.
    $resuelto = [IO.Path]::GetFullPath($fixture)
    if ($resuelto -eq $fixture -and $resuelto.StartsWith($tempBase, [StringComparison]::OrdinalIgnoreCase) -and
        [IO.Path]::GetFileName($resuelto).StartsWith('blood-tools-test-')) {
        if (Test-Path -LiteralPath $resuelto) { Remove-Item -LiteralPath $resuelto -Recurse -Force }
    } else { throw 'No se pudo verificar la ruta temporal; no se eliminó.' }
}
