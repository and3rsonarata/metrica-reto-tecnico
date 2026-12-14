# Reto Técnico | Casino Atlantic City 2026

Reto técnico para el flujo de **Depósito mediante la pasarela "Pago con QR"**.

## Estructura del repositorio

```
metrica-reto-tecnico/
├── gherkin/
│   └── deposito_pago_qr.feature      # Actividades 1 y 2: escenarios Gherkin + etiquetas
├── docs/
│   ├── 01-estrategia-pruebas.md      # Actividades 3, 4 y 5: estrategias, herramientas, caja negra
│   └── 02-performance.md             # Actividades 6 y 7: plan de performance y punto de quiebre
├── sql/
│   └── consultas.sql                 # Actividades 8 y 9: consultas SQL Server
└── automatizacion/                   # Actividad 10: automatización del login (Java)
    ├── pom.xml
    ├── README.md
    └── src/test/java/com/atlanticcity/...
```

## Mapa de actividades

| # | Actividad | Entregable |
|---|-----------|-----------|
| 1 | Casos de prueba en Gherkin (Happy, Alternative, Negative, Exception, Security, Performance) | `gherkin/deposito_pago_qr.feature` |
| 2 | Etiquetas `@critical`, `@smoke`, `@regression` | `gherkin/deposito_pago_qr.feature` |
| 3 | Estrategias de prueba funcionales y no funcionales | `docs/01-estrategia-pruebas.md` |
| 4 | Herramientas | `docs/01-estrategia-pruebas.md` |
| 5 | Técnicas de caja negra con ejemplos | `docs/01-estrategia-pruebas.md` |
| 6 | Evaluación técnica de performance | `docs/02-performance.md` |
| 7 | Métricas para el punto de quiebre | `docs/02-performance.md` |
| 8 y 9 | Consultas SQL Server | `sql/consultas.sql` |
| 10 | Automatización del login | `automatizacion/` |

## Metodología y stack de automatización

- **Lenguaje:** Java 17
- **Herramientas:** Selenium WebDriver + JUnit 5 + Maven
- **Patrón de diseño:** **Page Object Model (POM)** para pruebas web
- **Ejecución:** `mvn test` (ver `automatizacion/README.md`)