package com.atlanticcity.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;

public class LoginPage extends BasePage {

    private final By campoUsuario = By.name("user");
    private final By campoPassword = By.name("password");
    private final By botonIniciarSesion = By.xpath("//button[normalize-space()='INICIAR SESIÓN']");
    private final By botonDepositar = By.xpath("//button[normalize-space()='DEPOSITAR']");

    public LoginPage(WebDriver driver) {
        super(driver);
    }

    public void ingresarUsuario(String usuario) {
        escribir(campoUsuario, usuario);
    }

    public void ingresarPassword(String password) {
        escribir(campoPassword, password);
    }

    public void clicEnIniciarSesion() {
        clic(botonIniciarSesion);
    }

    public boolean sesionIniciada() {
        return estaVisible(botonDepositar);
    }
}
