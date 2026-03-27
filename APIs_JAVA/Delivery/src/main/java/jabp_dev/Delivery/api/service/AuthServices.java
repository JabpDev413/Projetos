package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.request.UsuarioRequest;
import jabp_dev.Delivery.api.dto.response.UsuarioResponse;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.enuns.TipoUsuario;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.UsuarioRepository;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
@AllArgsConstructor
public class AuthServices {

    private UsuarioRepository usuarioRepository;
    private UtilsService utilsService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    public UsuarioResponse login(String email, String password){
        if (email.isEmpty()){
            throw new ErrorException("Informe o e-mail");
        }
        if (password.isEmpty()){
            throw new ErrorException("Informe a senha");
        }
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(email);
        if (usuarioOptional.isEmpty()){
            throw new ErrorException("E-mail não cadastrado");
        }

        Usuario usuario = usuarioOptional.get();
        if (passwordEncoder.matches( password,usuario.getPassword())){
            throw new ErrorException("Senha invalida");
        }
        return new UsuarioResponse(
                usuarioOptional.get().getId(),
                usuarioOptional.get().getNome(),
                usuarioOptional.get().getEndereco(),
                usuarioOptional.get().getEmail(),
                utilsService.gerarToken(email),
                usuarioOptional.get().getTipo(),
                usuario.getCoordenadas()
        );
    }

    @Transactional
    public UsuarioResponse register(UsuarioRequest usuario){
        if (usuario.nome().isEmpty()){
            throw new ErrorException("Nome não informado");
        }
        if (usuario.email().isEmpty()){
            throw new ErrorException("E-mail não informado");
        }
        if (usuario.coordenadas().isEmpty()){
            throw new ErrorException("Endereço não informado");
        }
        if (usuario.senha().isEmpty()){
            throw new ErrorException("Senha não informada");
        }
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario.email());
        if (usuarioOptional.isPresent()){
            throw new ErrorException("E-mail já cadastrado");
        }

        String senha = passwordEncoder.encode(usuario.senha());
        TipoUsuario tipoUsuario = usuario.tipoUsuario().equals("CLIENTE") ? TipoUsuario.CLIENTE : TipoUsuario.ENTREGADOR;
        Usuario request = Usuario.builder()
                .nome(usuario.nome())
                .email(usuario.email())
                .password(senha)
                .telefone(usuario.telefone())
                .tipo(tipoUsuario)
                .endereco(usuario.endereco())
                .coordenadas(usuario.coordenadas())
                .whatsapp(usuario.whatsapp())
                .build();
        Usuario response = usuarioRepository.save(request);
        if (response.getId() > 0){
            return new UsuarioResponse(
                    response.getId(),
                    response.getNome(),
                    response.getEndereco(),
                    response.getEmail(),
                    utilsService.gerarToken(response.getEmail()),
                    response.getTipo(),
                    response.getCoordenadas()
            );
        }else{
            throw new ErrorException("Não foi possível realizar o cadastro");
        }
    }

    @Transactional
    public UsuarioResponse registrarAdm(UsuarioRequest usuario){
        if (usuario.nome().isEmpty()){
            throw new ErrorException("Nome não informado");
        }
        if (usuario.email().isEmpty()){
            throw new ErrorException("E-mail não informado");
        }
        if (usuario.endereco().isEmpty()){
            throw new ErrorException("Endereço não informado");
        }
        if (usuario.senha().isEmpty()){
            throw new ErrorException("Senha não informada");
        }
        Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(usuario.email());
        if (usuarioOptional.isPresent()){
            throw new ErrorException("E-mail já cadastrado");
        }
        String senha = passwordEncoder.encode(usuario.senha());
        Usuario request = Usuario.builder()
                .nome(usuario.nome())
                .email(usuario.email())
                .password(senha)
                .telefone(usuario.telefone())
                .tipo(TipoUsuario.ADMIN)
                .endereco(usuario.endereco())
                .coordenadas(usuario.coordenadas())
                .build();
        Usuario response = usuarioRepository.save(request);
        if (response.getId() > 0){
            return new UsuarioResponse(
                    response.getId(),
                    response.getNome(),
                    response.getEndereco(),
                    response.getEmail(),
                    utilsService.gerarToken(response.getEmail()),
                    response.getTipo(),
                    response.getCoordenadas()
            );
        }else{
            throw new ErrorException("Não foi possível realizar o cadastro");
        }
    }
}
