@EP05 @HU27 @noFuncional @seguridad
Feature: HU27 - Iniciar sesión institucional
  Como estudiante
  Quiero iniciar sesión con mi identidad institucional
  Para acceder a mis reportes y solicitudes

  Background:
    Given estoy en la pantalla de inicio de sesión institucional

  @PA-HU27-01 @CA1 @positivo
  Scenario: Inicio de sesión correcto
    Given mi cuenta de estudiante está activa
    And tengo credenciales válidas
    When inicio sesión institucional
    Then entro a "Mis reportes"
    And accedo solo a las funciones permitidas para estudiante

  @PA-HU27-02 @CA2 @negativo
  Scenario: Contraseña incorrecta
    Given mi cuenta existe pero escribo una contraseña errónea
    When intento iniciar sesión
    Then no se abre sesión
    And el mensaje no revela información secreta

  @PA-HU27-03 @DataTable @negativo
  Scenario Outline: Credenciales inválidas con mensaje genérico
    Given intento iniciar sesión con el correo "<correo>"
    And la contraseña "<contrasena>"
    When envío el formulario de inicio de sesión
    Then no se abre sesión
    And el mensaje mostrado es "<mensaje>"
    And el mensaje no indica si el correo existe

    Examples:
      | correo                 | contrasena   | mensaje                  |
      | milagros@campus.edu.pe | clave_mala_1 | Credenciales incorrectas |
      | milagros@campus.edu.pe | clave_mala_2 | Credenciales incorrectas |
      | invitado@campus.edu.pe | clave_mala_3 | Credenciales incorrectas |
