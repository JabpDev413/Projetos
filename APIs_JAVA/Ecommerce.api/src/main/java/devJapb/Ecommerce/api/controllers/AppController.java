package devJapb.Ecommerce.api.controllers;

import devJapb.Ecommerce.api.dto.request.UsuarioRegistroDtoRequest;
import devJapb.Ecommerce.api.dto.responses.AppCategorysResponse;
import devJapb.Ecommerce.api.dto.responses.AppPaymentMethodResponse;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.services.AppService;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/app")
@AllArgsConstructor
@CrossOrigin(origins = "*")
public class AppController {

    private AppService appService;

    @GetMapping("/findAllCategorys")
    public List<AppCategorysResponse> findAllCategorys()throws Exception{
        try {
            return appService.findAllCategorys();
        }catch (Exception e){
            throw new CustomException("Não foi possivel buscar as categorias.\nVerificar sua conexão.");
        }
    }

    @PutMapping("/editUser")
    public ResponseEntity<?> editUsuario(@RequestBody UsuarioRegistroDtoRequest request) throws Exception{
        try {
            return appService.editUsuario(request);
        }catch (Exception e) {
            throw new CustomException(e.getMessage());
        }
    }

    @GetMapping("/findAllPaymentMethod")
    public List<AppPaymentMethodResponse> findAllPaymentMethod()throws Exception{
        try {
            return appService.findAllPaymentMethod();
        }catch (Exception e){
            throw new CustomException("Não foi possivel buscar os metodos de pagamento.\nVerificar sua conexão.");
        }
    }
}
