@EP01 @HU02 @funcional
Feature: HU02 - Registrar objeto encontrado
  Como personal de seguridad
  Quiero registrar un objeto encontrado
  Para que los estudiantes puedan localizar el hallazgo y el equipo de
  custodia sepa qué objeto recibió

  Background:
    Given soy personal de seguridad autorizado
    And estoy en el formulario "Registrar hallazgo"

  @PA-HU02-01 @CA1 @positivo
  Scenario: Hallazgo publicado por seguridad
    Given ingreso los siguientes datos del hallazgo:
      | campo       | valor                   |
      | categoría   | Llaves                  |
      | descripción | Llavero con tres llaves |
      | zona        | Cafetería               |
    When confirmo el registro del hallazgo
    Then se asigna un código de hallazgo
    And el hallazgo queda con estado "Reportado"

  @PA-HU02-02 @CA2 @negativo
  Scenario: Zona de hallazgo omitida
    Given describo unas llaves sin registrar dónde aparecieron
    When intento registrar el hallazgo
    Then se solicita completar la zona
    And no se crea el hallazgo

  @PA-HU02-03 @DataTable @negativo
  Scenario Outline: Campos obligatorios del hallazgo
    Given completo el formulario dejando vacío el campo "<campo_omitido>"
    When intento registrar el hallazgo
    Then se solicita completar "<campo_omitido>"
    And no se crea el hallazgo

    Examples:
      | campo_omitido |
      | categoría     |
      | descripción   |
      | zona          |
