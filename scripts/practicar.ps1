#Requires -Version 7.0
[CmdletBinding()]
param(
    [ValidateRange(1, 999)][int]$Ejercicio,
    [switch]$Continuar,
    [ValidateSet('test', 'check', 'leer', 'pista')][string]$Accion = 'test',
    [ValidateRange(1, 3)][int]$Pista = 1,
    [ValidateSet('auto', 'vm', 'native')][string]$Motor = 'auto'
)
$ErrorActionPreference = 'Stop'
# Nonzero native exits are normal for unsolved exercises and are handled explicitly.
$PSNativeCommandUseErrorActionPreference = $false
$repo = Split-Path -Parent $PSScriptRoot
$catalogo = @(Get-Content (Join-Path $PSScriptRoot 'ejercicios.json') -Raw | ConvertFrom-Json)
$estadoPath = Join-Path $repo '.practica/progreso.json'

function Read-Progreso {
    if (Test-Path -LiteralPath $estadoPath) {
        try {
            $datos = Get-Content -LiteralPath $estadoPath -Raw | ConvertFrom-Json -AsHashtable
            if ($datos.Version -ne 1 -or $datos.Ejercicios -isnot [System.Collections.IDictionary]) {
                throw 'Formato desconocido.'
            }
            return $datos
        } catch {
            Write-Warning 'No se pudo leer el progreso local. Se considera pendiente; se reconstruirá al probar.'
        }
    }
    return @{ Version = 1; Ejercicios = @{} }
}

function Save-Progreso($Datos) {
    $directorio = Split-Path -Parent $estadoPath
    [void](New-Item -ItemType Directory -Path $directorio -Force)
    $temporal = $estadoPath + '.tmp'
    $Datos | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $temporal -Encoding utf8
    Move-Item -LiteralPath $temporal -Destination $estadoPath -Force
}

function Get-Firma($Item, [string]$Version) {
    # Exercises are independent. Changes in another exercise must not erase this one's progress.
    $archivos = @(
        Get-ChildItem -LiteralPath $repo -Filter '*.blood' -File
        Get-ChildItem -LiteralPath (Join-Path $repo $Item.Carpeta) -Filter '*.blood' -File
        foreach ($nivel in Get-ChildItem -LiteralPath (Join-Path $repo 'niveles') -Directory) {
            Get-ChildItem -LiteralPath $nivel.FullName -Filter '*.blood' -File
        }
    ) | Sort-Object FullName -Unique
    $lineas = @('schema=1', "compiler=$Version", "id=$($Item.Id)", "engine=$($Item.Motor)")
    foreach ($archivo in $archivos) {
        $relativo = [IO.Path]::GetRelativePath($repo, $archivo.FullName)
        $lineas += $relativo + ':' + (Get-FileHash -LiteralPath $archivo.FullName -Algorithm SHA256).Hash
    }
    $bytes = [Text.Encoding]::UTF8.GetBytes($lineas -join "`n")
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace('-', '') }
    finally { $sha.Dispose() }
}

function Get-Estado($Item, $Datos, [string]$Version) {
    if (-not $Datos.Ejercicios.Contains($Item.Id)) { return 'Pendiente' }
    if ($Datos.Ejercicios[$Item.Id].Firma -eq (Get-Firma $Item $Version)) { return 'Verificado' }
    return 'Revalidar'
}

function Invoke-Blood([string[]]$Argumentos) {
    $salida = @(& blood @Argumentos 2>&1)
    $codigo = $LASTEXITCODE
    $salida | ForEach-Object { Write-Host $_ }
    return @{ Codigo = $codigo; Texto = ($salida -join "`n") }
}

function Test-Resumen([string]$Texto) {
    $resumen = @($Texto -split "`r?`n" | Where-Object { $_ -match '\bpicked=\d+\b' -and $_ -match '\bpassed=\d+\b' }) | Select-Object -Last 1
    if (-not $resumen) { return $false }
    $cuentas = @{}
    foreach ($nombre in @('picked', 'passed', 'failed', 'skipped', 'refused')) {
        $coincidencia = [regex]::Match($resumen, "\b$nombre=(\d+)\b")
        if (-not $coincidencia.Success) { return $false }
        $cuentas[$nombre] = [int]$coincidencia.Groups[1].Value
    }
    return ($cuentas.picked -gt 0 -and $cuentas.passed -eq $cuentas.picked -and
        $cuentas.failed -eq 0 -and $cuentas.skipped -eq 0 -and $cuentas.refused -eq 0)
}

try {
    if ($Continuar -and $PSBoundParameters.ContainsKey('Ejercicio')) {
        throw 'Usa -Continuar o -Ejercicio, no ambos.'
    }
    $version = 'compilador-no-disponible'
    $compilador = Get-Command blood -ErrorAction SilentlyContinue
    if ($compilador) {
        $versionSalida = @(& blood --version 2>&1)
        if ($LASTEXITCODE -eq 0) { $version = ($versionSalida -join "`n").Trim() }
    }
    $datos = Read-Progreso
    if ($Continuar) {
        $seleccion = $catalogo | Where-Object { (Get-Estado $_ $datos $version) -ne 'Verificado' } | Select-Object -First 1
        if (-not $seleccion) {
            Write-Host 'Todos los ejercicios están verificados. Continúa con docs/PROYECTO-FINAL.md.'
            exit 0
        }
    } elseif ($PSBoundParameters.ContainsKey('Ejercicio')) {
        $seleccion = $catalogo | Where-Object { [int]$_.Id -eq $Ejercicio } | Select-Object -First 1
        if (-not $seleccion) { throw "No existe el ejercicio $Ejercicio. Ejecuta el script sin argumentos para ver la ruta." }
    } else {
        $filas = foreach ($item in $catalogo) {
            [pscustomobject]@{ Id = $item.Id; Nivel = $item.Nivel; Tema = $item.Titulo; Estado = Get-Estado $item $datos $version }
        }
        $filas | Format-Table -AutoSize | Out-Host
        $completados = @($filas | Where-Object Estado -eq 'Verificado').Count
        Write-Host "Verificados: $completados/$($catalogo.Count). Progreso local, no publicado."
        Write-Host 'Siguiente: .\scripts\practicar.ps1 -Continuar'
        Write-Host 'Leer: .\scripts\practicar.ps1 -Continuar -Accion leer'
        exit 0
    }

    Write-Host ("Ejercicio {0}: {1}" -f $seleccion.Id, $seleccion.Titulo)
    Write-Host ("Concepto: {0}" -f (Join-Path $repo $seleccion.Concepto))
    Write-Host ("Archivo: {0}" -f (Join-Path $repo ($seleccion.Carpeta + '/ejercicio.blood')))
    if ($Accion -eq 'leer') {
        Get-Content -LiteralPath (Join-Path $repo ($seleccion.Carpeta + '/README.md')) | Out-Host
        exit 0
    }
    if ($Accion -eq 'pista') {
        Write-Host ("Pista {0}/3: {1}" -f $Pista, $seleccion.Pistas[$Pista - 1])
        exit 0
    }
    if (-not $compilador -or $version -eq 'compilador-no-disponible') {
        throw 'Blood no está disponible. Abre una terminal nueva; consulta docs/INSTALACION.md.'
    }
    if ($Motor -eq 'auto') { $Motor = $seleccion.Motor }
    Write-Host "Motor: $Motor"
    Push-Location $repo
    try {
        $firmaAntes = Get-Firma $seleccion $version
        $resultado = Invoke-Blood @('check')
        if ($resultado.Codigo -ne 0) {
            if ($Accion -eq 'test') {
                $datos.Ejercicios.Remove($seleccion.Id)
                Save-Progreso $datos
            }
            Write-Host 'No se ejecutaron tests: primero corrige el diagnóstico de compilación.'
            exit $resultado.Codigo
        }
        if ($Accion -eq 'check') {
            Write-Host 'Sintaxis y tipos correctos. Este comando no marca el ejercicio como verificado.'
            exit 0
        }
        $resultado = Invoke-Blood @('test', '-k', ('e' + $seleccion.Id + '_'), '--engine', $Motor)
        $firmaDespues = Get-Firma $seleccion $version
        if ($resultado.Codigo -eq 0 -and (Test-Resumen $resultado.Texto) -and $firmaAntes -eq $firmaDespues) {
            $datos.Ejercicios[$seleccion.Id] = @{
                Firma = $firmaDespues; Compilador = $version; Motor = $Motor
                VerificadoUtc = [DateTime]::UtcNow.ToString('o')
            }
            Save-Progreso $datos
            Write-Host 'Tests verificados. Añade un caso propio y explica tu solución en PROGRESO.md.'
            Write-Host 'Continúa con: .\scripts\practicar.ps1 -Continuar'
            exit 0
        }
        $datos.Ejercicios.Remove($seleccion.Id)
        Save-Progreso $datos
        if ($resultado.Codigo -eq 0) {
            Write-Host 'No se registra progreso: faltan tests válidos o los archivos cambiaron mientras se comprobaban.'
            exit 1
        }
        Write-Host 'Todavía pendiente. Lee el caso que falló y prueba -Accion pista; usa -Pista 2 o 3 si lo necesitas.'
        exit $resultado.Codigo
    } finally { Pop-Location }
} catch {
    Write-Host ("Error: {0}" -f $_.Exception.Message)
    exit 1
}
