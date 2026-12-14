package com.atlanticcity.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import java.time.Duration;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class HomePage extends BasePage {

    private static final String URL = "https://www.casinoatlanticcity.com/";

    // Cerrar anuncio
    private final By botonCerrarModal = By.id("optiRealclosePopupImage");

    public void cerrarModales() {
    WebDriverWait esperaCorta = new WebDriverWait(driver, Duration.ofSeconds(8));
    try {
        esperaCorta.until(ExpectedConditions.elementToBeClickable(botonCerrarModal)).click();
    } catch (TimeoutException e) {
    }
}

    private final By botonIniciarSesionHeader = By.xpath(
            "//span[normalize-space()='INGRESAR']");

    public HomePage(WebDriver driver) {
        super(driver);
    }

    public void abrir() {
        driver.get(URL);
    }

    public void clicEnIniciarSesion() {
        clic(botonIniciarSesionHeader);
    }

    
}