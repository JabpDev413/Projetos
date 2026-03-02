package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.request.*;
import jabp_dev.Delivery.api.dto.response.HomeDataResponse;
import jabp_dev.Delivery.api.service.HomeService;
import jabp_dev.Delivery.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@AllArgsConstructor
@RequestMapping("/menu")
public class HomeController {

    private HomeService homeService;
    private UtilsService utilsService;

    @GetMapping("/listarProdutosAtivosEPromocao")
    public HomeDataResponse listarProdutosAtivosEPromocoes(){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/listarProdutosAtivosEPromocao");
        map.put("fileName", "homeController");
        map.put("parametros", "");
        map.put("usuario", null);
        utilsService.gravarLogs(map);
        return homeService.listarProdutosAtivosEPromocoes();
    }
}
