# Usar el selector

Requiere PowerShell 7. Desde la raíz, `scripts/practicar.ps1` ofrece una lista con estos estados:

| Estado | Significado |
|---|---|
| Pendiente | No hay una comprobación válida guardada. |
| Verificado | Pasaron los tests de los archivos y compilador actuales. |
| Revalidar | Hay una comprobación anterior, pero cambiaron archivos o compilador. |

`-Continuar` selecciona el primer ejercicio que no esté verificado. No impide elegir otro mediante `-Ejercicio`; la secuencia es una recomendación, no un bloqueo.

## Leer y pedir ayuda

```powershell
.\scripts\practicar.ps1 -Continuar -Accion leer
.\scripts\practicar.ps1 -Continuar -Accion pista -Pista 1
.\scripts\practicar.ps1 -Continuar -Accion pista -Pista 2
```

Leer y pedir pistas funciona aunque no tengas instalado Blood. No modifica ejercicios ni registra éxitos. La lista puede mostrar Revalidar si no puede comprobar la versión del compilador.

## Qué se registra

Solo la acción `test` puede registrar un éxito, después de `blood check` y de obtener un resumen de tests que confirme casos seleccionados, todos aprobados, ninguno omitido ni rechazado. Los resultados reutilizados por la caché también son válidos si Blood los informa como aprobados. Un código de salida cero sin ese resumen no basta.

El selector guarda `.practica/progreso.json`, ignorado por Git. No modifica PROGRESO.md: ese archivo es tu bitácora manual. Nunca se envía el progreso local a GitHub.

La huella incluye la implementación y tests del ejercicio, los archivos Blood compartidos de la raíz y los ejemplos de nivel, el motor configurado y la versión del compilador. Cambiar otro reto independiente no borra los éxitos anteriores; cambiar los tests del mismo reto exige revalidarlo. Los ejercicios no deben llamar funciones de otros retos.

No es un sistema de evaluación contra trampas: si cambias los tests, evalúas tu nueva versión. Conserva los criterios originales y añade casos. Un estado verificado tampoco demuestra que hayas entendido el tema.

Si los archivos cambian durante la comprobación, no se guarda el éxito. Si el JSON local está dañado, el selector avisa y reconstruye el registro en la próxima prueba; no cambia tu código.

## Compilación y motores

```powershell
.\scripts\practicar.ps1 -Ejercicio 11 -Accion check
.\scripts\practicar.ps1 -Ejercicio 11
.\scripts\practicar.ps1 -Ejercicio 12 -Motor native
```

`check` comprueba el paquete completo y no marca ningún ejercicio. El ejercicio 11 necesita native en Windows, incluso con MemFs. La VM es suficiente para los demás ejercicios.

Para repetir los tests generativos con más semillas:

```text
blood test -k e12_ --engine vm --seeds 100
```

## Fallos esperados

Un reto sin resolver termina con código distinto de cero. El selector conserva ese comportamiento: es útil al automatizar. Mira el caso concreto, añade una hipótesis y vuelve a intentar. [Ayuda con diagnósticos](DIAGNOSTICOS.md).
