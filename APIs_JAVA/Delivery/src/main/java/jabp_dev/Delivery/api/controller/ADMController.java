package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.request.HomeSalvarCategoriasRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarProdutoRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarPromocaoRequest;
import jabp_dev.Delivery.api.dto.request.MetodosPagamentoRequest;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.LinkedHashMap;
import java.util.Map;

@RestController
@AllArgsConstructor
@RequestMapping("/adm")
public class ADMController {



//    @PostMapping("/incluirProduto")
//    public void salvarProduto(@RequestBody HomeSalvarProdutoRequest request){
//        Map<String, Object> map = new LinkedHashMap<>();
//        map.put("methodName", "/incluirProduto");
//        map.put("fileName", "homeController");
//        map.put("parametros", request.toString());
//        map.put("usuario", null);
//        utilsService.gravarLogs(map);
//        homeService.salvarProduto(request);
//    }
//
//    @PostMapping("/incluirCategoria")
//    public void salvarCategorias(@RequestBody HomeSalvarCategoriasRequest request){
//        Map<String, Object> map = new LinkedHashMap<>();
//        map.put("methodName", "/incluirCategoria");
//        map.put("fileName", "homeController");
//        map.put("parametros", request.toString());
//        map.put("usuario", null);
//        utilsService.gravarLogs(map);
//        homeService.salvarCategorias(request);
//    }
//
//    @PostMapping("/incluirPromocao")
//    public void salvarPromocao(@RequestBody HomeSalvarPromocaoRequest request){
//        Map<String, Object> map = new LinkedHashMap<>();
//        map.put("methodName", "/incluirPromocao");
//        map.put("fileName", "homeController");
//        map.put("parametros", request.toString());
//        map.put("usuario", null);
//        utilsService.gravarLogs(map);
//        homeService.incluirPromocao(request);
//    }

//    @PostMapping("/incluirMetodosPagamentos")
//    public void incluirMetodosPagamento(@RequestBody MetodosPagamentoRequest request){
//        homeService.incluirMetodosPagamento(request);
//    }
}
