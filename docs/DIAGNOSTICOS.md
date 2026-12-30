# Entender un resultado rojo

## Blood no se reconoce

Es un problema de instalación o PATH, todavía no del ejercicio. Abre una terminal nueva y prueba `blood --version`. Consulta [instalación](INSTALACION.md).

## Falla blood check

Lee archivo, línea y código de diagnóstico. Como el paquete se comprueba completo, un error de sintaxis en otro ejercicio también puede bloquear la ejecución actual. Corrígelo antes de interpretar tests.

Casos habituales: falta mut en la llamada, una vista intenta escapar del dueño, se usa un valor después de move o se copió sintaxis de otro lenguaje. Reduce el caso y consulta `blood guide ownership`.

## assertion_failed: obtenido != esperado

El código se ejecutó, pero el resultado no cumple el caso. Es lo esperado para una plantilla. Identifica la entrada del test y simula tu función a mano antes de cambiarla. No cambies el esperado para aceptar una implementación incorrecta.

## host effects require native execution

El motor elegido no puede ejecutar ese test en esta versión. Para el ejercicio 11 usa el selector, que elige native, o `blood test -k e11_ --engine native`. MemFs evita usar archivos reales, pero no elimina ese requisito del motor.

## No hay tests seleccionados

Comprueba el id y el prefijo, por ejemplo `e01_`. El selector no registra éxito si el resumen no confirma tests aprobados. Los prefijos `concepto_nNN_` corresponden a ejemplos resueltos, no a tus retos.

## Parecía terminado y aparece Revalidar

Cambiaste la implementación, sus tests, un ejemplo compartido o el compilador. Ejecuta otra vez el ejercicio. El registro mide una comprobación concreta, no un logro permanente ni una calificación.

## Falló una prueba generativa

Lee el caso y el token de repetición que imprima Blood. Conserva un test de regresión pequeño con esa entrada. Más semillas aumentan la exploración, pero no demuestran corrección para todos los valores.
