# language: es
##
## TEMPLATE DE ESCENARIO BDD — ProjectBase
## =========================================
## Instrucciones:
##   1. Reemplazar TODO lo que está entre < > con los valores reales del proyecto.
##   2. Borrar los bloques de ejemplo que no apliquen.
##   3. Nunca mezclar keywords en español e inglés.
##   4. Guardar en docs/07_tests/bdd/<dominio>/<funcionalidad>.feature
##   5. El BA debe aprobar este archivo antes de que el ingeniero implemente los steps.
##
## Niveles de escritura:
##   Nivel 1: El agente IA genera este archivo. El BA valida.
##   Nivel 2: El BA describe en lenguaje natural. El agente convierte. El BA valida.
##   Nivel 3: El BA completa este template directamente.
##

Característica: <Nombre de la funcionalidad en lenguaje de negocio>
  Como <rol del usuario que usa esta funcionalidad>
  Quiero <qué quiere hacer>
  Para <qué valor de negocio obtiene>

  ## ------------------------------------------------------------
  ## ANTECEDENTES
  ## Pasos comunes a TODOS los escenarios de esta Característica.
  ## Si no hay pasos comunes, borrar esta sección.
  ## ------------------------------------------------------------
  Antecedentes:
    Dado que el sistema está disponible
    Y <condición inicial común a todos los escenarios>

  ## ------------------------------------------------------------
  ## ESCENARIO HAPPY PATH
  ## El caso que siempre debe funcionar. Obligatorio.
  ## ------------------------------------------------------------
  Escenario: <Descripción del caso exitoso en lenguaje de negocio>
    Dado que <contexto inicial — estado del sistema o del usuario>
    Y <condición adicional si aplica>
    Cuando <acción principal que realiza el usuario>
    Y <acción adicional si aplica>
    Entonces <resultado principal visible para el usuario>
    Y <resultado secundario si aplica>

  ## ------------------------------------------------------------
  ## ESCENARIO DE ERROR
  ## Qué pasa cuando algo sale mal. Obligatorio.
  ## ------------------------------------------------------------
  Escenario: <Descripción del caso de error en lenguaje de negocio>
    Dado que <contexto inicial>
    Cuando <acción que desencadena el error>
    Entonces <mensaje de error o comportamiento esperado>
    Y <estado del sistema después del error>

  ## ------------------------------------------------------------
  ## ESCENARIO DE ACCESO SIN PERMISOS
  ## Obligatorio si la funcionalidad tiene restricción de rol.
  ## Borrar si no aplica RBAC.
  ## ------------------------------------------------------------
  Escenario: Usuario sin permisos intenta acceder a la funcionalidad
    Dado que estoy autenticado como "<usuario>" con rol "<rol_sin_permisos>"
    Cuando intento acceder a <la funcionalidad restringida>
    Entonces debo ser redirigido al dashboard
    Y debo ver el mensaje "No tenés permisos para acceder a esta sección"

  ## ------------------------------------------------------------
  ## ESCENARIO PARAMETRIZADO
  ## Para validar múltiples variantes con la misma lógica.
  ## Recomendado para validaciones de formularios.
  ## Borrar si no aplica.
  ## ------------------------------------------------------------
  Esquema del escenario: <Descripción general del caso parametrizado>
    Dado que <contexto inicial>
    Cuando <acción con parámetro "<parametro>">
    Entonces <resultado esperado con "<valor_esperado>">

    Ejemplos:
      | parametro         | valor_esperado                        |
      | <valor caso 1>    | <resultado esperado caso 1>           |
      | <valor caso 2>    | <resultado esperado caso 2>           |
      | <valor caso 3>    | <resultado esperado caso 3>           |

  ## ------------------------------------------------------------
  ## ESCENARIO DE CASO BORDE
  ## Situación límite o poco frecuente pero válida.
  ## Recomendado. Borrar si no aplica.
  ## ------------------------------------------------------------
  Escenario: <Descripción del caso borde>
    Dado que <contexto del caso borde>
    Cuando <acción en el límite del sistema>
    Entonces <comportamiento esperado en ese límite>
