package com.dispositivos.api_monedas.controller;

import com.dispositivos.api_monedas.service.AuthService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/monedas")
@CrossOrigin("*")
public class MonedasController {

    private final AuthService authService;

    public MonedasController(AuthService authService) {
        this.authService = authService;
    }

    @GetMapping("/listar")
    public ResponseEntity<?> listar(
            @RequestHeader(value = "Authorization", required = false) String auth) {

        if (!authService.validarToken(auth)) {
            return ResponseEntity.status(403).body("Acceso denegado: token inválido");
        }

        List<Map<String, Object>> monedas = new ArrayList<>();
        monedas.add(Map.of("id", 1, "nombre", "Dólar"));
        monedas.add(Map.of("id", 2, "nombre", "Euro"));
        monedas.add(Map.of("id", 3, "nombre", "Peso Mexicano"));

        return ResponseEntity.ok(monedas);
    }

    @PostMapping("/listarporperiodo")
    public ResponseEntity<?> listarPorPeriodo(
            @RequestHeader(value = "Authorization", required = false) String auth,
            @RequestBody Map<String, Object> body) {

        if (!authService.validarToken(auth)) {
            return ResponseEntity.status(403).body("Acceso denegado: token inválido");
        }

        int idMoneda = (int) body.get("idMoneda");
        String fechaInicio = body.get("fechaInicio").toString();
        String fechaFin = body.get("fechaFin").toString();

        List<Map<String, Object>> cambios = new ArrayList<>();

        cambios.add(Map.of("fecha", fechaInicio, "valor", 3.52));
        cambios.add(Map.of("fecha", fechaFin, "valor", 3.55));

        return ResponseEntity.ok(cambios);
    }
}
