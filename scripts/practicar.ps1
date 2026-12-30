[CmdletBinding()]
param(
    [ValidateRange(1, 12)][int]$Ejercicio,
    [ValidateSet('test', 'check')][string]$Accion = 'test',
    [ValidateSet('auto', 'vm', 'native')][string]$Motor = 'auto'
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$catalogo = Get-Content (Join-Path $PSScriptRoot 'ejercicios.json') -Raw | ConvertFrom-Json
if (-not $PSBoundParameters.ContainsKey('Ejercicio')) {
    $catalogo | Format-Table Id, Nivel, Titulo, Motor, Carpeta -AutoSize
    Write-Host 'Ejemplo: .\scripts\practicar.ps1 -Ejercicio 1'
    exit 0
}
if (-not (Get-Command blood -ErrorAction SilentlyContinue)) {
    throw 'Blood no está en PATH. Abre una terminal nueva; consulta docs/INSTALACION.md.'
}
$seleccion = $catalogo | Where-Object { [int]$_.Id -eq $Ejercicio }
if ($Motor -eq 'auto') { $Motor = $seleccion.Motor }
Write-Host ('Ejercicio {0}: {1}' -f $seleccion.Id, $seleccion.Titulo)
Write-Host ('Motor: {0}' -f $Motor)
Write-Host ('Enunciado: {0}' -f (Join-Path $repo ($seleccion.Carpeta + '/README.md')))
Push-Location $repo
try {
    & blood check
    $resultado = $LASTEXITCODE
    if ($resultado -eq 0 -and $Accion -eq 'test') {
        $filtro = 'e{0:00}_' -f $Ejercicio
        & blood test -k $filtro --engine $Motor
        $resultado = $LASTEXITCODE
        if ($resultado -ne 0) {
            Write-Host 'Los tests describen la meta. Completa ejercicio.blood y vuelve a intentar.'
        }
    }
} finally { Pop-Location }
exit $resultado
