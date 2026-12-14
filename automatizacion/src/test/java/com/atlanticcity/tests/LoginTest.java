package com.atlanticcity.tests;

import com.atlanticcity.pages.HomePage;
import com.atlanticcity.pages.LoginPage;
import com.atlanticcity.utils.DriverFactory;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.openqa.selenium.WebDriver;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class LoginTest {

    private static final String USUARIO = "Testcalimaco34";
    private static final String PASSWORD = "Testcalimaco34";

    private WebDriver driver;

    @BeforeEach
    void abrirNavegador() {
        driver = DriverFactory.crearChrome();
    }

    @Test
    void loginConCredencialesValidas() {
        HomePage home = new HomePage(driver);
        LoginPage login = new LoginPage(driver);

        home.abrir();
        home.cerrarModales();
        home.clicEnIniciarSesion();
        login.ingresarUsuario(USUARIO);
        login.ingresarPassword(PASSWORD);
        login.clicEnIniciarSesion();
        assertTrue(login.sesionIniciada());
    }

    @AfterEach
    void cerrarNavegador() {
        if (driver != null) {
            driver.quit();
        }
    }
}
