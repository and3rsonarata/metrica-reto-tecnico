# language: es
@deposito @pago-qr
Característica: Depósito mediante la pasarela "Pago con QR"
  Como jugador autenticado del casino online
  Quiero depositar dinero escaneando un código QR (Plin, Yape y otros)
  Para recargar mi saldo de forma rápida y segura

  Antecedentes:
    Dado que el jugador "Testcalimaco34" ha iniciado sesión
    Y hace clic en el botón "DEPOSITAR" del header
    Y selecciona la pasarela "Pago con QR"

  # ======================================================================
  # HAPPY PATH
  # ======================================================================

  @happy @smoke @critical @regression
  Escenario: Depósito exitoso con un monto rápido
    Cuando selecciona el monto rápido "S/100"
    Y hace clic en "SIGUIENTE"
    Entonces el sistema genera un código QR válido
    Y el depósito se registra con estado "Pendiente"
    Cuando el jugador paga el QR desde su app de billetera
    Y la pasarela confirma el pago
    Entonces el depósito cambia a estado "Exitoso"
    Y el saldo del jugador se incrementa en S/100
    Y se muestra un mensaje de confirmación

  @happy @critical @regression
  Esquema del escenario: Depósito exitoso con cada monto rápido
    Cuando selecciona el monto rápido "<monto>"
    Y hace clic en "SIGUIENTE"
    Entonces el sistema genera un código QR por el monto "<monto>"

    Ejemplos:
      | monto |
      | S/10  |
      | S/100 |
      | S/300 |

  @happy @regression
  Escenario: Depósito exitoso con "Otro monto" válido
    Cuando selecciona "Otro monto" e ingresa "250"
    Y hace clic en "SIGUIENTE"
    Entonces el sistema genera un código QR por S/250

  # ======================================================================
  # ALTERNATIVE PATH
  # ======================================================================

  @alternative @regression
  Escenario: Cambiar de monto rápido antes de continuar
    Cuando selecciona el monto rápido "S/10"
    Y luego selecciona el monto rápido "S/300"
    Y hace clic en "SIGUIENTE"
    Entonces el QR se genera por S/300

  @alternative @regression
  Escenario: Alternar entre monto rápido y "Otro monto"
    Cuando selecciona el monto rápido "S/100"
    Y selecciona "Otro monto" e ingresa "75"
    Y hace clic en "SIGUIENTE"
    Entonces el QR se genera por S/75

  @alternative @regression
  Escenario: Regresar desde la pantalla de Pago con QR a la lista de pasarelas
    Cuando hace clic en la flecha de retroceso
    Entonces visualiza la lista de pasarelas de depósito

  @alternative @regression
  Escenario: Regenerar el QR luego de que expiró
    Dado que el jugador generó un QR por S/100
    Y el QR expiró
    Cuando solicita generar un nuevo QR
    Entonces se genera un QR distinto al anterior
    Y el QR anterior queda inválido

  # ======================================================================
  # NEGATIVE PATH
  # ======================================================================

  @negative @smoke @critical @regression
  Escenario: El botón "SIGUIENTE" está deshabilitado sin monto
    Entonces el botón "SIGUIENTE" se muestra deshabilitado

  @negative @critical @regression
  Esquema del escenario: Montos fuera de rango o inválidos
    Cuando selecciona "Otro monto" e ingresa "<monto>"
    Entonces no se permite continuar
    Y se muestra el mensaje de validación "<mensaje>"

    Ejemplos:
      | monto  | mensaje                                  |
      | 9.99   | Monto mínimo por transacción: S/10       |
      | 0      | Monto mínimo por transacción: S/10       |
      | -50    | Monto inválido                           |
      | 500.01 | El monto máximo por transacción es S/500 |
      | 1000   | El monto máximo por transacción es S/500 |
      | abc    | Monto inválido                           |
      | 1e2    | Monto inválido                           |
      | 10.555 | Monto inválido                           |

  @negative @regression
  Escenario: Campo "Otro monto" vacío
    Cuando selecciona "Otro monto" y lo deja vacío
    Entonces el botón "SIGUIENTE" permanece deshabilitado

  @negative @regression
  Escenario: Caracteres especiales y espacios en el monto
    Cuando selecciona "Otro monto" e ingresa " 1@0# "
    Entonces el campo no acepta caracteres especiales
    Y el botón "SIGUIENTE" permanece deshabilitado

  @negative @regression
  Escenario: El jugador abandona el pago y el QR no se paga
    Dado que el jugador generó un QR por S/100
    Cuando el QR expira sin ser pagado
    Entonces el depósito queda en estado "Fallido" o "Expirado"
    Y el saldo del jugador no cambia

  @negative @regression
  Escenario: Pago con saldo insuficiente en la billetera del jugador
    Dado que el jugador generó un QR por S/100
    Cuando intenta pagar desde una billetera sin saldo suficiente
    Entonces la pasarela rechaza el pago
    Y el depósito queda en estado "Fallido"

  # ======================================================================
  # EXCEPTION PATH (fallas del sistema)
  # ======================================================================

  @exception @critical @regression
  Escenario: Timeout de la pasarela al generar el QR
    Dado que la pasarela de pago no responde dentro del tiempo límite
    Cuando selecciona el monto rápido "S/100"
    Y hace clic en "SIGUIENTE"
    Entonces se muestra un mensaje amigable de error
    Y no se genera ningún QR
    Y no se descuenta ni acredita saldo
    Y el jugador puede reintentar

  @exception @critical @regression
  Escenario: La pasarela responde con error 500
    Dado que la pasarela de pago responde con error 500
    Cuando selecciona el monto rápido "S/100"
    Y hace clic en "SIGUIENTE"
    Entonces se muestra un mensaje de error genérico sin detalles técnicos
    Y el error queda registrado en el log

  @exception @critical @regression
  Escenario: Pasarela caída o en mantenimiento
    Dado que la pasarela de pago no está disponible
    Entonces el sistema informa que el servicio no está disponible temporalmente
    Y no permite generar QR

  @exception @critical @regression
  Escenario: Confirmación de pago duplicada
    Dado que el jugador pagó un QR de S/100
    Cuando la pasarela envía dos veces la misma notificación
    Entonces el saldo se acredita una sola vez

  @exception @regression
  Escenario: Pérdida de conexión del jugador mientras visualiza el QR
    Dado que el jugador generó un QR
    Cuando pierde la conexión a internet y luego la recupera
    Entonces el sistema consulta el estado real del depósito
    Y muestra el estado correcto

  @exception @regression
  Escenario: Sesión expirada al hacer clic en "SIGUIENTE"
    Dado que la sesión del jugador expiró
    Cuando hace clic en "SIGUIENTE"
    Entonces se solicita iniciar sesión nuevamente
    Y no se genera ningún QR

  @exception @regression
  Escenario: Error de base de datos al registrar el depósito
    Dado que la base de datos no está disponible
    Cuando intenta generar un QR
    Entonces no se genera el QR
    Y se muestra un mensaje de error

  @exception @regression
  Escenario: Doble clic en "SIGUIENTE"
    Cuando selecciona "S/100" y hace doble clic rápido en "SIGUIENTE"
    Entonces se genera un solo QR
    Y se registra un solo depósito

  # ======================================================================
  # SECURITY PATH
  # ======================================================================

  @security @critical @regression
  Escenario: No permite reutilizar un QR ya pagado
    Dado que el jugador pagó un QR por S/100
    Cuando se intenta pagar nuevamente el mismo QR
    Entonces la pasarela rechaza el pago
    Y el saldo no se acredita por segunda vez

  @security @critical @regression
  Escenario: No permite pagar un QR expirado
    Dado que el QR generado expiró
    Cuando se intenta pagar ese QR
    Entonces el pago es rechazado

  @security @critical @regression
  Escenario: Manipulación del monto en la petición
    Cuando el jugador modifica el monto en la petición HTTP a "1"
    Entonces el backend valida el monto
    Y rechaza la petición

  @security @critical @regression
  Escenario: Monto del QR distinto al monto confirmado
    Dado que se generó un QR por S/10
    Cuando la pasarela confirma un pago por un monto diferente
    Entonces el sistema no acredita el saldo
    Y marca el depósito para revisión

  @security @critical @regression
  Escenario: Un jugador no puede acceder al QR o depósito de otro jugador
    Dado que existe un QR generado por otro jugador
    Cuando "Testcalimaco35" intenta acceder a ese QR mediante su identificador
    Entonces el sistema responde acceso denegado

  @security @critical @regression
  Escenario: Acceso al módulo de depósito sin autenticación
    Dado que el usuario no ha iniciado sesión
    Cuando intenta acceder directamente a la URL de Pago con QR
    Entonces es redirigido al inicio de sesión

  @security @regression
  Escenario: Inyección de scripts y SQL en el campo monto
    Cuando ingresa "<script>alert(1)</script>" o "100'; DROP TABLE Depositos;--" en "Otro monto"
    Entonces el sistema rechaza la entrada
    Y no ejecuta el script ni la sentencia

  @security @regression
  Escenario: La comunicación se realiza por HTTPS
    Cuando se genera un QR
    Entonces todas las peticiones usan HTTPS
    Y el QR no expone datos sensibles del jugador

  @security @regression
  Escenario: Límite de intentos de generación de QR
    Cuando el jugador genera QR repetidamente en un corto periodo
    Entonces el sistema aplica un límite de intentos
    Y bloquea temporalmente nuevas solicitudes

  # ======================================================================
  # PERFORMANCE PATH
  # ======================================================================

  @performance @critical @regression
  Escenario: La generación del QR toma menos de 3 segundos
    Cuando selecciona el monto rápido "S/100"
    Y hace clic en "SIGUIENTE"
    Entonces el QR se visualiza en menos de 3 segundos

  @performance @critical @regression
  Escenario: Múltiples depósitos en simultáneo
    Dado que 100 jugadores distintos generan un QR al mismo tiempo
    Entonces el 95% de las solicitudes responde en menos de 3 segundos
    Y la tasa de errores es menor al 1%
    Y cada depósito se registra una sola vez con su QR único

  @performance @regression
  Escenario: Carga sostenida de depósitos
    Dado una carga sostenida de 50 depósitos por minuto durante 30 minutos
    Entonces el tiempo de respuesta no se degrada más del 10%
    Y no hay fugas de memoria ni conexiones abiertas

  @performance @regression
  Escenario: Pico de tráfico (spike) en la generación de QR
    Dado un incremento repentino de 10 a 300 usuarios en 30 segundos
    Entonces el sistema se mantiene disponible
    Y se recupera a tiempos normales al terminar el pico
