package com.dispositivos.api_monedas.service;

import org.springframework.stereotype.Service;

@Service
public class AuthService {

    private static final String VALID_TOKEN = "TOKEN1234XYZ";

    public boolean validarToken(String authorizationHeader) {
        if (authorizationHeader == null) return false;

        // Espera el formato: "Bearer TOKEN1234XYZ"
        if (!authorizationHeader.startsWith("Bearer ")) return false;

        String token = authorizationHeader.substring(7); // quitar "Bearer "
        return VALID_TOKEN.equals(token);
    }
}
