package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.request.UsuarioRequest;
import jabp_dev.Delivery.api.dto.response.UsuarioResponse;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.service.AuthServices;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@AllArgsConstructor
@RequestMapping("/auth")
public class AuthController {

    private AuthServices authServices;

    @GetMapping("/login")
    public UsuarioResponse login(@RequestParam String email, @RequestParam String password){
        return authServices.login(email,password);
    }

    @PostMapping("/register")
    public UsuarioResponse register(@RequestBody UsuarioRequest usuario){
        return authServices.register(usuario);
    }

    @PostMapping("/incluirADM")
    public UsuarioResponse registrarAdm(@RequestBody UsuarioRequest request){
        return authServices.registrarAdm(request);
    }
}
