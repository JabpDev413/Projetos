package jabpdev.nahora.api.controller;

import jabpdev.nahora.api.dto.response.HomeResponse;
import jabpdev.nahora.api.entity.Usuario;
import jabpdev.nahora.api.service.HomeService;
import jabpdev.nahora.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

@RestController
@AllArgsConstructor
@RequestMapping("/menu")
public class HomeController {

    private HomeService homeService;
    private UtilsService utilsService;

    @GetMapping("/listarProdutosAtivosEPromocao")
    public List<HomeResponse> listarProdutosAtivosEPromocoes(){
        System.out.println("entrou");
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/listarProdutosAtivosEPromocao");
        map.put("fileName", "homeController");
        map.put("parametros", "");
        map.put("usuario", null);
        utilsService.gravarLogs(map);
        return homeService.listarProdutosAtivosEPromocoes();
    }
}
