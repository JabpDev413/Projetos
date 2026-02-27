package com.jabpDev.app_spring_api.controller;

import com.jabpDev.app_spring_api.entity.Usuario;
import com.jabpDev.app_spring_api.exceptions.RecursoNaoEncontradoException;
import com.jabpDev.app_spring_api.security.JwtUtils;
import com.jabpDev.app_spring_api.service.UsuarioService;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.Optional;

@RestController
@AllArgsConstructor
@RequestMapping("/auth")
public class AuthController {
    private UsuarioService usuarioService;
    private PasswordEncoder passwordEncoder;


    @PostMapping("/register")
    public ResponseEntity<?> registrarUsuario(@RequestBody Map<String, String> body){
        Usuario usuario= usuarioService.registrarUsuario(body.get("userName"), body.get("password"));
        return ResponseEntity.ok(usuario);
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> body){
        Optional<Usuario> usuario = usuarioService.buscarPorUserName(body.get("userName"));
        if (usuario.isPresent() && passwordEncoder.matches( body.get("password"),usuario.get().getPassword())){
            String token = JwtUtils.generatedToken(usuario.get().getUserName());
            return ResponseEntity.ok(Map.of("token", token));
        }
        throw new RecursoNaoEncontradoException("Credenciais invalidas");
    }
}
