package devJapb.Ecommerce.api.services;

import devJapb.Ecommerce.api.dto.request.UsuarioRegistroDtoRequest;
import devJapb.Ecommerce.api.dto.responses.UserTokenDtoResponse;
import devJapb.Ecommerce.api.entity.Usuario;
import devJapb.Ecommerce.api.enuns.RoleEnum;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.repository.UsuarioRepository;
import devJapb.Ecommerce.api.utils.JwtService;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
@AllArgsConstructor
public class AuthService {

    private UsuarioRepository usuarioRepository;
    private JwtService jwtService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    public ResponseEntity<?> login(String email, String password){
        try{
            Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(email);
            if (usuarioOptional.isEmpty()) {
                throw new CustomException("E-mail não cadastrado");
            }
            Usuario usuario = usuarioOptional.get();
            if (passwordEncoder.matches(usuario.getPassword(), password)) {
                throw new CustomException("Senha incorreta");
            }
            return ResponseEntity.ok(new UserTokenDtoResponse(
                    usuario.getName(),
                    usuario.getRole(),
                    usuario.getAvatar(),
                    usuario.getEmail(),
                    usuario.getTaxId(),
                    jwtService.generateToken(usuario, usuario.getRole().name())));
        } catch (Exception e) {
            throw new CustomException("Error ao realizar login");
        }
    }

    @Transactional
    public ResponseEntity<?> register(UsuarioRegistroDtoRequest request) throws Exception{
        try {
            Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(request.email());
            if (usuarioOptional.isPresent()){
                throw new CustomException("E-mail cadastrado para: " + usuarioOptional.get().getName());
            }
            String password = passwordEncoder.encode(request.password());
            Usuario usuario = Usuario.builder()
                    .name(request.name())
                    .role(request.role() ? RoleEnum.CUSTOMER : RoleEnum.SELLER)
                    .avatar(request.avatar())
                    .email(request.email())
                    .password(password)
                    .taxId(request.taxId())
                    .build();
            Usuario response = usuarioRepository.save(usuario);
            if (response.getId() > 0){
                return ResponseEntity.ok(
                        new UserTokenDtoResponse(
                                response.getName(),
                                response.getRole(),
                                response.getAvatar(),
                                response.getEmail(),
                                response.getTaxId(),
                        jwtService.generateToken(response, response.getRole().name())
                        ));
            }else{
                throw new CustomException("Não foi possível realizar seu cadastro\nTente novamente");
            }
        } catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthServide: " + e.getMessage());
            throw new CustomException("Erro interno do servidor");
        }
    }
}
