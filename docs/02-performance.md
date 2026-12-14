# Evaluación de performance – Depósito "Pago con QR"

## 6. Propuesta de evaluación técnica

### Objetivos
- Confirmar que la generación del QR responde en **< 3 s**.
- Validar el comportamiento con depósitos simultáneos.
- Encontrar el **punto de quiebre** y verificar la recuperación.

### Alcance
- **Endpoint de generación de QR** (con la pasarela real o simulada).
- **Webhook de confirmación** de pago.
- **Registro del depósito** en SQL Server y actualización del saldo.

### Flujo a simular (script)
1. Login (token de sesión)
2. Generar QR (monto aleatorio entre 10 y 500)
3. Simular la confirmación de pago (webhook)
4. Consultar el estado del depósito

### Tipos de prueba
| Prueba | Carga | Duración | Objetivo |
|--------|-------|----------|----------|
| **Línea base** | 1 – 5 usuarios | 5 min | Tiempos de referencia |
| **Carga** | Concurrencia esperada en hora pico (ej. 100 usuarios) | 30 min | Cumplir SLA |
| **Estrés** | Incremento gradual: 100 → 200 → 400 → 800… | Hasta fallar | Punto de quiebre |
| **Picos (spike)** | 10 → 300 usuarios en 30 s | 10 min | Resistencia a picos y recuperación |
| **Resistencia (soak)** | 50% de la carga pico | 2 – 4 h | Fugas de memoria / conexiones |

### Criterios de aceptación
- Generación de QR p95 < 3 s
- Tasa de errores < 1%
- Sin depósitos duplicados ni saldos inconsistentes
- CPU < 80% y memoria < 85% en carga esperada

### Herramientas
JMeter para generar carga · Grafana para monitoreo · SSMS / DMVs para observar SQL Server · WireMock para simular la pasarela.

### Resultados y reporte
Gráficas de tiempo de respuesta vs. usuarios, tabla de métricas, cuellos de botella detectados y recomendaciones.

---

## 7. Métricas para determinar el punto de quiebre

El **punto de quiebre** es la carga a partir de la cual el sistema incumple los criterios de aceptación o deja de responder correctamente.

### Métricas de la aplicación
| Métrica | Señal de quiebre |
|---------|------------------|
| Tiempo de respuesta (promedio, p90, p95, p99) | p95 > 3 s |
| Throughput (peticiones / seg) | Deja de crecer aunque suban los usuarios |
| Tasa de errores (HTTP 5xx, timeouts) | > 1% y en aumento |
| Usuarios concurrentes | Carga en la que aparecen los primeros fallos |
| Tiempo de espera de la pasarela | Aumento de timeouts |

### Métricas de infraestructura
| Métrica | Señal de quiebre |
|---------|------------------|
| CPU | Sostenida > 85% |
| Memoria | Crecimiento continuo / > 85% |
| Red (ancho de banda, latencia) | Saturación |
| Hilos y pool de conexiones | Pool agotado |

### Métricas de BD
| Métrica | Señal de quiebre |
|---------|------------------|
| Consultas lentas | Aumento de duración |
| Bloqueos (locks) y deadlocks | Presencia constante |
| Conexiones activas | Cerca del máximo |
| Esperas (wait stats), I/O de disco | Incremento sostenido |
