@EP05 @HU40 @noFuncional @trazabilidad
Feature: HU40 - Auditar cambios de custodia
  Como administrador institucional
  Quiero auditar los cambios de custodia
  Para reconstruir quién modificó un registro de custodia y detectar
  cambios no autorizados

  @PA-HU40-01 @CA1 @positivo
  Scenario: Trazabilidad de movimientos
    Given soy administrador autorizado
    And el objeto "REC-101" tuvo dos cambios de ubicación por distintos agentes:
      | actor                  | fecha      | anterior       | nueva          |
      | Lucía de la Cruz       | 28/11/2026 | Sin asignar    | Depósito A, E1 |
      | Agente de seguridad 02 | 30/11/2026 | Depósito A, E1 | Depósito A, E2 |
    When abro "Auditoría de custodia"
    Then veo actor, fecha, objeto y ubicación anterior y nueva por evento

  @PA-HU40-02 @CA2 @negativo
  Scenario: Acceso a auditoría sin permisos
    Given soy personal de seguridad sin permiso de auditoría
    When intento consultar el registro institucional de cambios
    Then se deniega el acceso
    And no se expone el historial reservado

  @PA-HU40-03 @DataTable @positivo @negativo
  Scenario Outline: Acceso a la auditoría según el rol
    Given mi rol es "<rol>" y mi permiso de auditoría es "<permiso>"
    When intento abrir "Auditoría de custodia"
    Then el resultado es "<resultado>"

    Examples:
      | rol                         | permiso | resultado        |
      | Administrador institucional | Sí      | Acceso concedido |
      | Personal de seguridad       | No      | Acceso denegado  |
      | Estudiante                  | No      | Acceso denegado  |
