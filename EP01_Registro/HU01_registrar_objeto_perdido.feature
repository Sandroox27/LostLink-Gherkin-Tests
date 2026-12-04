@EP01 @HU01 @funcional
Feature: HU01 - Registrar objeto perdido
  Como estudiante
  Quiero registrar un objeto perdido
  Para que la comunidad pueda identificar mi pertenencia y ayudarme a
  recuperarla sin recorrer varias oficinas

  Background:
    Given soy estudiante con sesión activa
    And estoy en el formulario "Reportar pérdida"

  @PA-HU01-01 @CA1 @positivo
  Scenario: Registro completo de pérdida
    Given describo "Mochila azul" con categoría "Mochilas" y zona "Biblioteca"
    When guardo el formulario de pérdida
    Then se crea un ID único para el reporte
    And el caso aparece en "Mis reportes" con estado "Abierto"

  @PA-HU01-02 @CA2 @negativo
  Scenario: Descripción obligatoria ausente
    Given he seleccionado la categoría "Mochilas" y la zona "Biblioteca"
    But la descripción está vacía
    When intento guardar el reporte
    Then se señala "Descripción" como obligatoria
    And no se crea ningún caso

  @PA-HU01-03 @DataTable @positivo
  Scenario Outline: Registro de pérdidas con distintos datos
    Given describo "<descripcion>" con categoría "<categoria>" y zona "<zona>"
    When guardo el formulario de pérdida
    Then el reporte se crea con estado "Abierto"
    And el reporte queda clasificado en la categoría "<categoria>"

    Examples:
      | descripcion                 | categoria    | zona                   |
      | Mochila azul con llavero    | Mochilas     | Biblioteca             |
      | Laptop gris con funda negra | Electrónicos | Laboratorio de cómputo |
      | Casaca negra talla M        | Ropa         | Cafetería              |
      | Llaves con cinta roja       | Llaves       | Pabellón A             |
