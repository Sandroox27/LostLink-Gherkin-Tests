@EP04 @HU23 @funcional
Feature: HU23 - Comprobar características de propiedad
  Como personal de seguridad
  Quiero comprobar las características de propiedad
  Para decidir con evidencia reservada si el reclamante es dueño y evitar
  devoluciones indebidas

  Background:
    Given soy personal de seguridad autorizado
    And existe un reclamo "Pendiente" para el objeto "REC-101"

  @PA-HU23-01 @CA1 @positivo
  Scenario: Aprobación con evidencia coincidente
    Given el solicitante demuestra un rasgo no público que coincide con el
    registro reservado
    When verifico la evidencia y apruebo
    Then se registra la decisión "Aprobada"
    And se registran la identidad del agente y la fecha
    But el objeto todavía no se entrega y sigue "En custodia"

  @PA-HU23-02 @CA2 @negativo
  Scenario: Evidencia insuficiente
    Given el reclamo solo repite datos de la ficha pública
    When intento aprobarlo sin justificación
    Then se impide la autorización de entrega
    And se exige documentar la evaluación

  @PA-HU23-03 @DataTable @positivo @negativo
  Scenario Outline: Verificación según la evidencia presentada
    Given el solicitante presenta "<evidencia>"
    And el rasgo no público coincide con el registro reservado: "<coincide>"
    When intento aprobar el reclamo sin justificación
    Then el resultado es "<resultado>"

    Examples:
      | evidencia                              | coincide | resultado             |
      | Iniciales MG en el bolsillo interior   | Sí       | Aprobada              |
      | Color azul visible en la ficha pública | No       | Entrega no autorizada |
