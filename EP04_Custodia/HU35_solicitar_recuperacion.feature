@EP04 @HU35 @funcional
Feature: HU35 - Solicitar recuperación de objeto
  Como estudiante
  Quiero solicitar la recuperación de un objeto
  Para que seguridad evalúe mi reclamación sin entregar el objeto solo
  porque se parece al mío

  Background:
    Given soy estudiante autenticada

  @PA-HU35-01 @CA1 @positivo
  Scenario: Reclamo del objeto en custodia
    Given el objeto "REC-101" está "En custodia"
    And no tengo una solicitud activa para "REC-101"
    When envío una solicitud con identificación y características reservadas
    Then se crea una solicitud con estado "Pendiente"
    And la solicitud queda vinculada a mi cuenta y a "REC-101"

  @PA-HU35-02 @CA2 @negativo
  Scenario: Reclamo duplicado
    Given ya tengo una solicitud "Pendiente" para "REC-101"
    When intento presentar otra solicitud para "REC-101"
    Then se muestra la solicitud existente
    And no se crea una segunda solicitud

  @PA-HU35-03 @DataTable @positivo
  Scenario Outline: Solicitudes sobre distintos hallazgos en custodia
    Given el objeto "<hallazgo>" está "En custodia"
    And no tengo una solicitud activa para "<hallazgo>"
    When envío una solicitud indicando como característica reservada "<detalle>"
    Then se crea una solicitud con estado "Pendiente" para "<hallazgo>"

    Examples:
      | hallazgo | detalle                                 |
      | REC-101  | Iniciales MG en el bolsillo interior    |
      | REC-102  | Cierre roto en el compartimento frontal |
      | REC-103  | Rayón en la tapa trasera                |
