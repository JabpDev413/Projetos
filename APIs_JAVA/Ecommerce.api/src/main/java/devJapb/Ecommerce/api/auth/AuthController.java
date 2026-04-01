package devJapb.Ecommerce.api.auth;

import devJapb.Ecommerce.api.dto.request.UsuarioLoginRequest;
import devJapb.Ecommerce.api.dto.request.UsuarioRegistroDtoRequest;
import devJapb.Ecommerce.api.dto.responses.UsuarioPasswordResetResponse;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.services.AuthService;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/auth")
@AllArgsConstructor
public class AuthController {

    private AuthService authService;

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody UsuarioLoginRequest request)throws Exception{
        try {
            if (request.email().isEmpty()){
                throw new CustomException("Informe seu e-mail para realizar login");
            }
            if (request.password().isEmpty()){
                throw new CustomException("Informe sua senha para realizar login");
            }

            return authService.login(request);
        } catch (Exception e) {
            throw new CustomException(e.getMessage());
        }
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(@RequestBody UsuarioRegistroDtoRequest request) throws Exception{
        try {
            if (request.email().isEmpty()){
                throw new CustomException("E-mail obrigatório para realizar cadastro");
            }
            if (request.password().isEmpty()){
                throw new CustomException("Senha obrigatória para realizar cadastro");
            }
            if (request.name().isEmpty()){
                throw new CustomException("Nome obrigatório para realizar cadastro");
            }
            if (!request.role()){
                if (request.taxId().isEmpty()){
                    throw new CustomException("CPF/CNPJ é obrigatório para cadastro de Empresa/Vendedor");
                }
            }
            return authService.register(request);
        }catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthController: " + e.getMessage());
            throw new CustomException("Erro interno do servidor");
        }
    }

    @GetMapping("/reset-code")
    public UsuarioPasswordResetResponse resetPasswordCode(@RequestParam String email) throws Exception{
        try {
            if (email.isEmpty()){
                throw new CustomException("Informe seu E-mail para redefinir sua senha");
            }
            return authService.resetPasswordCode(email);
        }catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthController: " + e.getMessage());
            throw new CustomException("Erro interno do servidor");
        }
    }

    @GetMapping("/reset-password")
    public ResponseEntity<?> resetPassword(@RequestParam String email, @RequestParam String password)throws Exception{
        try {
            if (password.isEmpty()){
                throw new CustomException("Informe sua nova senha");
            }
            return ResponseEntity.ok(authService.resetPassword(email,password));
        }catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthController: " + e.getMessage());
            throw new CustomException("Erro interno do servidor");
        }
    }

    @GetMapping("/verifi-code")
    public ResponseEntity<?> verificarCode(@RequestParam Integer code, @RequestParam String email)throws Exception{
        try {
            if (code.equals(0)){
                throw new CustomException("Informe o código enviado no seu e-mail");
            }
            return ResponseEntity.ok(authService.verificarCode(code,email));
        }catch (CustomException ce){
            throw new CustomException(ce.getMessage());
        } catch (Exception e) {
            System.err.println("Erro no AuthController: " + e.getMessage());
            throw new CustomException("Erro interno do servidor");
        }
    }
}
