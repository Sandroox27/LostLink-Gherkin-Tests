@EP04 @HU22 @funcional
Feature: HU22 - Revisar solicitudes de recuperación
  Como personal de seguridad
  Quiero revisar las solicitudes de recuperación
  Para atender primero las reclamaciones pendientes y no dejar estudiantes
  sin respuesta

  Background:
    Given soy personal de seguridad con sesión activa

  @PA-HU22-01 @CA1 @positivo
  Scenario: Bandeja de solicitudes pendientes
    Given existen las siguientes solicitudes pendientes:
      | solicitud | objeto  | solicitante        | fecha      | estado    |
      | SOL-028   | REC-101 | Milagros Gutiérrez | 01/12/2026 | Pendiente |
      | SOL-029   | REC-102 | Estudiante prueba  | 01/12/2026 | Pendiente |
    When abro la bandeja de solicitudes
    Then veo ambas solicitudes con fecha, objeto, solicitante y estado

  @PA-HU22-02 @CA2 @negativo
  Scenario: Reclamo ya resuelto
    Given la solicitud "SOL-030" ya está "Rechazada"
    When intento procesarla otra vez como "Pendiente"
    Then el sistema impide una segunda decisión
    And la solicitud conserva el estado "Rechazada"

  @PA-HU22-03 @DataTable @negativo
  Scenario Outline: Una solicitud resuelta no admite otra decisión
    Given la solicitud "SOL-030" está "<estado_actual>"
    When intento "<accion>"
    Then el sistema impide una segunda decisión
    And la solicitud conserva el estado "<estado_final>"

    Examples:
      | estado_actual | accion                  | estado_final |
      | Rechazada     | marcarla como Pendiente | Rechazada    |
      | Rechazada     | aprobarla               | Rechazada    |
      | Aprobada      | rechazarla              | Aprobada     |
