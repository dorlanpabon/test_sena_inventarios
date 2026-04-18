package com.inventario.util;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

public final class DatabaseConfig {
    private static final Properties PROPERTIES = load();

    private DatabaseConfig() {
    }

    private static Properties load() {
        Properties properties = new Properties();
        try (InputStream inputStream = DatabaseConfig.class.getClassLoader().getResourceAsStream("application.properties")) {
            if (inputStream == null) {
                throw new IllegalStateException("No se encontro application.properties");
            }
            properties.load(inputStream);
            return properties;
        } catch (IOException e) {
            throw new IllegalStateException("No fue posible cargar la configuracion de base de datos", e);
        }
    }

    public static String get(String key) {
        return PROPERTIES.getProperty(key);
    }
}
