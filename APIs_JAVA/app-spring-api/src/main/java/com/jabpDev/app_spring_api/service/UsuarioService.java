package com.jabpDev.app_spring_api.service;

import com.jabpDev.app_spring_api.entity.Usuario;
import com.jabpDev.app_spring_api.exceptions.RecursoNaoEncontradoException;
import com.jabpDev.app_spring_api.repository.UsuarioRepository;
import lombok.AllArgsConstructor;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class UsuarioService {
    private UsuarioRepository usuarioRepository;
    private PasswordEncoder passwordEncoder;

    public UsuarioService(UsuarioRepository usuarioRepository){
        this.passwordEncoder = new BCryptPasswordEncoder();
        this.usuarioRepository = usuarioRepository;
    }

    public Usuario registrarUsuario(String username, String password){
        String senhaEncoder = passwordEncoder.encode(password);
        Usuario usuario = Usuario.builder()
                .userName(username)
                .password(senhaEncoder)
                .build();
        return usuarioRepository.save(usuario);
    }

    public Optional<Usuario> buscarPorUserName(String username){
        return Optional.ofNullable(usuarioRepository.findByUserName(username).orElseThrow(() -> new RecursoNaoEncontradoException("Usuário não encontrado")));
    }
}
