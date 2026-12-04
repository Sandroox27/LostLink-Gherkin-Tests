@EP05 @HU34 @noFuncional @seguridad
Feature: HU34 - Verificar correo institucional
  Como estudiante
  Quiero verificar mi correo institucional
  Para confirmar que controlo mi correo universitario antes de usar
  funciones restringidas

  @PA-HU34-01 @CA1 @positivo
  Scenario: Verificación con enlace vigente
    Given mi cuenta tiene los siguientes datos:
      | correo                           | estado                    |
      | milagros.gutierrez@campus.edu.pe | Pendiente de verificación |
    And tengo un enlace de confirmación válido
    When abro el enlace de confirmación
    Then la cuenta cambia a "Verificada"
    And el enlace queda utilizado

  @PA-HU34-02 @CA2 @negativo
  Scenario: Enlace vencido
    Given mi cuenta tiene los siguientes datos:
      | correo                           | estado                    |
      | milagros.gutierrez@campus.edu.pe | Pendiente de verificación |
    And mi enlace de verificación ha expirado
    When intento usarlo
    Then no se verifica la cuenta
    And se ofrece solicitar otro enlace

  @PA-HU34-03 @DataTable @positivo @negativo
  Scenario Outline: Resultado de la verificación según el enlace
    Given mi cuenta está "Pendiente de verificación"
    And mi enlace de confirmación está "<estado_enlace>"
    When abro el enlace de confirmación
    Then la cuenta queda "<estado_cuenta>"
    And el sistema indica que "<resultado>"

    Examples:
      | estado_enlace | estado_cuenta             | resultado                 |
      | vigente       | Verificada                | el enlace queda utilizado |
      | vencido       | Pendiente de verificación | puede pedir otro enlace   |
