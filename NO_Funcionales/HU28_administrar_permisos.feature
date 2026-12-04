@EP05 @HU28 @noFuncional @seguridad
Feature: HU28 - Administrar permisos
  Como administrador institucional
  Quiero administrar permisos
  Para limitar la consulta de datos sensibles y la autorización de entregas
  a los roles correspondientes

  @PA-HU28-01 @CA1 @positivo
  Scenario: Cambio de rol por administrador
    Given soy administrador autorizado
    And existe la siguiente cuenta de agente:
      | cuenta           | rol                   | permisos actuales |
      | Lucía de la Cruz | Personal de seguridad | Ninguno adicional |
    When asigno el permiso "Consultar inventario"
    Then la nueva autorización queda guardada
    And queda vinculada al administrador que la aplicó

  @PA-HU28-02 @CA2 @negativo
  Scenario: Escalamiento de privilegios
    Given soy estudiante sin privilegios administrativos
    When intento modificar mi propio rol
    Then el cambio se rechaza
    And conservo mis permisos originales

  @PA-HU28-03 @DataTable @negativo
  Scenario Outline: Intentos de cambiar el propio rol sin autorización
    Given mi rol actual es "<rol_actual>" sin privilegios administrativos
    When intento cambiar mi propio rol a "<rol_solicitado>"
    Then el cambio se rechaza
    And mi rol sigue siendo "<rol_actual>"

    Examples:
      | rol_actual            | rol_solicitado              |
      | Estudiante            | Administrador institucional |
      | Estudiante            | Personal de seguridad       |
      | Personal de seguridad | Administrador institucional |
