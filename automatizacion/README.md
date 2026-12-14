# Automatización - Casino Atlantic City

Script que automatiza el inicio de sesión descrito en el **Anexo 3** del reto.

## Metodología: Page Object Model (POM)

Se usa **POM**: cada pantalla del sitio es una clase Java que contiene sus elementos y acciones. Las pruebas solo "llaman" a esas acciones.

**Beneficios:** código ordenado, reutilizable y fácil de mantener (si cambia un botón, se corrige en un solo lugar).

## Stack

| Herramienta | Uso |
|-------------|-----|
| Java 17 | Lenguaje |
| Selenium WebDriver 4 | Control del navegador (Chrome) |
| JUnit 5 | Ejecución de la prueba |
| Maven | Gestión de dependencias y ejecución |

## Estructura

```
src/test/java/com/atlanticcity/
├── pages/
│   ├── BasePage.java      # Clic y escritura con espera
│   ├── HomePage.java      # Página principal (abrir URL, botón "Iniciar sesión")
│   └── LoginPage.java     # Formulario de login (usuario, contraseña, botón)
├── tests/
│   └── LoginTest.java     # Prueba con los pasos del reto
└── utils/
    └── DriverFactory.java # Crea el navegador Chrome
```

## Pasos automatizados

1. Abrir Google Chrome con la URL del casino
2. Clic en "Iniciar sesión" de la cabecera
3. Ingresar usuario y contraseña
4. Clic en "Iniciar sesión"
5. Cerrar el navegador

## Cómo ejecutar

Requisitos: **Java 17+**, **Maven** y **Google Chrome** instalados.

```bash
cd automatizacion
mvn test
```