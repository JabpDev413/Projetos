package devJapb.Ecommerce.api.controllers;

import devJapb.Ecommerce.api.dto.responses.AppCategorysResponse;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.services.AppService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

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
}
