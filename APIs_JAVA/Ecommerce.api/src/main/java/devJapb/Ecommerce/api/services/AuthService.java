package devJapb.Ecommerce.api.services;

import devJapb.Ecommerce.api.dto.request.UsuarioLoginRequest;
import devJapb.Ecommerce.api.dto.request.UsuarioRegistroDtoRequest;
import devJapb.Ecommerce.api.dto.responses.UserTokenDtoResponse;
import devJapb.Ecommerce.api.dto.responses.UsuarioPasswordResetResponse;
import devJapb.Ecommerce.api.entity.PasswordReset;
import devJapb.Ecommerce.api.entity.Stores;
import devJapb.Ecommerce.api.entity.Usuario;
import devJapb.Ecommerce.api.enuns.RoleEnum;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.repository.PasswordResetRepository;
import devJapb.Ecommerce.api.repository.StoresRepository;
import devJapb.Ecommerce.api.repository.UsuarioRepository;
import devJapb.Ecommerce.api.utils.JwtService;
import devJapb.Ecommerce.api.utils.Utils;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Optional;

@Service
@AllArgsConstructor
public class AuthService {

    private UsuarioRepository usuarioRepository;
    private JwtService jwtService;
    private PasswordResetRepository passwordResetRepository;
    private Utils utils;
    private StoresRepository storesRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    public ResponseEntity<?> login(UsuarioLoginRequest request){
        try{
            Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(request.email());
            if (usuarioOptional.isEmpty()) {
                throw new CustomException("E-mail não cadastrado");
            }
            Usuario usuario = usuarioOptional.get();
            if (passwordEncoder.matches(usuario.getPassword(), request.password())) {
                throw new CustomException("Senha incorreta");
            }
            Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
            Stores stores = new Stores();
            if (storesOptional.isPresent()){
                stores = storesOptional.get();
            }
            return ResponseEntity.ok(new UserTokenDtoResponse(
                    usuario.getName(),
                    usuario.getRole(),
                    usuario.getAvatar(),
                    usuario.getEmail(),
                    usuario.getTaxId(),
                    jwtService.generateToken(usuario, usuario.getRole().name()),
                    stores.getNomeLoja(),
                    stores.getAtive(),
                    usuario.getEndereco(),
                    usuario.getTelefone(),
                    stores.getAlertEmail(),
                    stores.getAlertPushNotification()
            ));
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
                Stores stores = Stores.builder()
                        .seller(response)
                        .nomeLoja(request.nomeLoja())
                        .documentId(request.taxId())
                        .balance(0.0)
                        .ative(true)
                        .alertEmail(true)
                        .alertPushNotification(true)
                        .build();
                Stores responseStore = storesRepository.save(stores);
                return ResponseEntity.ok(
                        new UserTokenDtoResponse(
                                response.getName(),
                                response.getRole(),
                                response.getAvatar(),
                                response.getEmail(),
                                response.getTaxId(),
                        jwtService.generateToken(response, response.getRole().name()),
                                responseStore.getNomeLoja(),
                                responseStore.getAtive(),
                                response.getEndereco(),
                                response.getTelefone(),
                                responseStore.getAlertEmail(),
                                responseStore.getAlertPushNotification()
                        ));
            }else{
                throw new CustomException("Não foi possível realizar seu cadastro\nTente novamente");
            }
        } catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthServide: " + e.getMessage());
            throw new CustomException(e.getMessage());
        }
    }

    @Transactional
    public UsuarioPasswordResetResponse resetPasswordCode(String email)throws Exception{
        try{
            Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(email);
            if (usuarioOptional.isEmpty()){
                throw new CustomException("E-mail não cadastrado");
            }
            Usuario usuario = usuarioOptional.get();
            int code = Integer.parseInt(Utils.generateVerificationCode());

            PasswordReset password = PasswordReset.builder()
                    .email(email)
                    .code(code)
                    .dataSolicitacao(LocalDateTime.now())
                    .verificado(false)
                    .expirado(false)
                    .build();
            PasswordReset response = passwordResetRepository.save(password);
            utils.enviarEmailRedefinirSenha(email, code, usuario.getName());
            return new UsuarioPasswordResetResponse(
                    response.getEmail()
            );
        }catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthServide: " + e.getMessage());
            throw new CustomException(e.getMessage());
        }
    }

    @Transactional
    public ResponseEntity<?> resetPassword(String email,String password)throws Exception{
        try{
            Optional<Usuario> usuarioOptional = usuarioRepository.findByEmail(email);
            String passwordNew = passwordEncoder.encode(password);
            Usuario usuario = usuarioOptional.get();
            usuario.setPassword(passwordNew);
            usuarioRepository.save(usuario);
            passwordResetRepository.deleteById(usuario.getEmail());
            return ResponseEntity.ok(200);
        }catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthServide: " + e.getMessage());
            throw new CustomException(e.getMessage());
        }
    }

    @Transactional
    public ResponseEntity<?> verificarCode(Integer code, String email)throws Exception{
        try {
            Optional<PasswordReset> passwordResetOptional = passwordResetRepository.findById(email);
            if (passwordResetOptional.isEmpty()){
                throw new CustomException("Não existe código de verificação para o e-mail informado");
            }
            if (passwordResetOptional.get().getExpirado()){
                throw new CustomException("Seu código de verificação ja expirou, por favor solicitar outro");
            }
            PasswordReset passwordReset = passwordResetOptional.get();
            if (passwordReset.getCode().equals(code)){
                passwordReset.setVerificado(true);
                passwordResetRepository.save(passwordReset);
                return ResponseEntity.ok(200);
            }else{
                throw new CustomException("Código informado não esta correto");
            }
        }catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthServide: " + e.getMessage());
            throw new CustomException(e.getMessage());
        }
    }
}
