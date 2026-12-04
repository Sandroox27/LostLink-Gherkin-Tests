@EP04 @HU24 @funcional
Feature: HU24 - Registrar devolución
  Como personal de seguridad
  Quiero registrar la devolución de un objeto
  Para dejar constancia de a quién se entregó el bien y cerrar
  correctamente su custodia

  Background:
    Given soy personal de seguridad autorizado

  @PA-HU24-01 @CA1 @positivo
  Scenario: Devolución autorizada
    Given la solicitud "SOL-028" está "Aprobada"
    And el objeto "REC-101" sigue "En custodia"
    When registro como receptor a "Milagros Gutiérrez" con fecha "02/12/2026"
    And confirmo la entrega física
    Then el objeto "REC-101" cambia a "Devuelto"
    And queda evidencia vinculada al reclamo con los siguientes datos:
      | receptor           | fecha      | agente           |
      | Milagros Gutiérrez | 02/12/2026 | Lucía de la Cruz |

  @PA-HU24-02 @CA2 @negativo
  Scenario: Entrega sin aprobación
    Given la solicitud "SOL-028" está "Pendiente"
    When intento confirmar la devolución
    Then la operación se bloquea
    And el objeto "REC-101" permanece "En custodia"

  @PA-HU24-03 @DataTable @positivo @negativo
  Scenario Outline: Devolución según el estado de la solicitud
    Given la solicitud "SOL-028" está "<estado_solicitud>"
    When intento confirmar la devolución
    Then el resultado es "<resultado>"
    And el objeto "REC-101" queda "<estado_objeto>"

    Examples:
      | estado_solicitud | resultado             | estado_objeto |
      | Aprobada         | Devolución registrada | Devuelto      |
      | Pendiente        | Operación bloqueada   | En custodia   |
      | Rechazada        | Operación bloqueada   | En custodia   |
