# Estrategia de pruebas – Depósito "Pago con QR"

## 3. Estrategias de prueba

### Pruebas funcionales
| Estrategia | Qué se valida en Pago con QR |
|-----------|------------------------------|
| **Smoke** | Login → DEPOSITAR → Pago con QR → monto válido → se genera QR |
| **Regresión** | Montos rápidos, "Otro monto", botón SIGUIENTE, mensajes de validación tras cada release |
| **Pruebas de UI / UX** | Textos, botones, estados habilitado/deshabilitado, "¿Cómo depositar?" |
| **Validación de datos** | Rango S/10 – S/500, decimales, caracteres no numéricos, valores límite |
| **Integración** | Web ↔ Backend ↔ Pasarela de pago ↔ Billetera (Plin/Yape) ↔ BD ↔ Saldo del jugador |
| **Pruebas de API** | Endpoints de generar QR (códigos HTTP, contratos, idempotencia) |
| **Pruebas de BD** | Registro correcto del depósito (monto, moneda, estado, fecha) y consistencia con el saldo |
| **End-to-End (E2E)** | Flujo completo de depósito exitoso hasta el saldo acreditado |

### Pruebas no funcionales
| Estrategia | Objetivo |
|-----------|----------|
| **Performance** | QR generado en < 3 s (p95) |
| **Carga** | Comportamiento con la concurrencia esperada en horas pico |
| **Estrés** | Encontrar el punto de quiebre |
| **Picos (spike)** | Respuesta ante subidas repentinas (promociones, eventos deportivos) |
| **Resistencia (soak)** | Estabilidad en carga sostenida (memoria, conexiones) |
| **Seguridad** | QR de un solo uso, expiración, manipulación de monto, HTTPS |
| **Resiliencia / Tolerancia a fallos** | Timeout, caída de la pasarela, reintentos, recuperación |
| **Compatibilidad** | Chrome, Edge, Firefox, Safari; Android e iOS; distintas resoluciones |
| **Usabilidad y accesibilidad** | Claridad de mensajes, tamaño del QR, contraste |
| **Confiabilidad / Disponibilidad** | Disponibilidad del servicio y consistencia de datos tras fallos |

## 4. Herramientas

| Propósito | Herramienta |
|-----------|-------------|
| Gestión de casos | Jira + Xray |
| Documentación BDD | Gherkin + Cucumber |
| Automatización UI | Selenium WebDriver (Java) / Playwright / Cypress |
| Automatización API | Postman + REST Assured |
| Performance, carga y estrés | Apache JMeter |
| Monitoreo durante pruebas | Grafana |
| Seguridad | OWASP ZAP, Burp Suite |
| Base de datos | SQL Server Management Studio (SSMS) |
| Inspección de red | Chrome DevTools, Fiddler, Charles Proxy |
| Mock de pasarela (fallas) | WireMock / MockServer |
| Compatibilidad | BrowserStack / LambdaTest |
| CI/CD | Jenkins / GitHub Actions |

## 5. Técnicas de caja negra

Las técnicas se aplican sobre las reglas del Anexo 1 (mínimo S/10, máximo S/500, montos rápidos y estados de depósito).

### Partición de equivalencia
Se divide el monto en clases válidas e inválidas.

| Clase | Rango | Ejemplo | Resultado |
|-------|-------|---------|-----------|
| Inválida (menor al mínimo) | < 10 | 5 | Rechaza |
| Válida | 10 – 500 | 250 | Genera QR |
| Inválida (mayor al máximo) | > 500 | 800 | Rechaza |
| Inválida (no numérica) | texto | "abc" | Rechaza |

### Análisis de valores límite
| Valor | Resultado esperado |
|-------|--------------------|
| 9.99 | Rechaza |
| 10 | Acepta |
| 10.01 | Acepta |
| 499.99 | Acepta |
| 500 | Acepta |
| 500.01 | Rechaza |

### Tabla de decisión
| Monto válido | Sesión activa | Pasarela disponible | Resultado |
|:-:|:-:|:-:|-----------|
| Sí | Sí | Sí | Genera QR |
| Sí | Sí | No | Mensaje de error |
| Sí | No | Sí | Pide iniciar sesión |
| No | Sí | Sí | Mensaje de validación |

### Transición de estados
Estados del depósito: `Pendiente → Exitoso` (pago confirmado), `Pendiente → Fallido` (rechazo/expiración).
Transiciones inválidas a probar: `Exitoso → Pendiente`, `Fallido → Exitoso` sin nuevo pago.

### Casos de uso / flujo de usuario
Recorrido completo: Login → DEPOSITAR → Pago con QR → elegir monto → SIGUIENTE → escanear QR → confirmación → saldo actualizado.
