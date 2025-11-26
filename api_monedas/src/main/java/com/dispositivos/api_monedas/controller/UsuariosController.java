package com.dispositivos.api_monedas.controller;

import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/usuarios")
@CrossOrigin("*")
public class UsuariosController {

    @GetMapping("/validar/{usuario}/{clave}")
    public Map<String, Object> validar(
            @PathVariable String usuario,
            @PathVariable String clave) {

        Map<String, Object> response = new HashMap<>();

        if(usuario.equals("admin") && clave.equals("123")){
            response.put("token", "TOKEN1234XYZ");
        } else {
            response.put("token", null);
        }

        return response;
    }
}
