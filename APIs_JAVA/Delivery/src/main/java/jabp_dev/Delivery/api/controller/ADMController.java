package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.response.adm.AdmPedidoPorStatusResponse;
import jabp_dev.Delivery.api.dto.response.adm.AdmPedidoResponse;
import jabp_dev.Delivery.api.dto.response.adm.ProdutosCategoriasResponse;
import jabp_dev.Delivery.api.service.ADMService;
import jabp_dev.Delivery.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@AllArgsConstructor
@RequestMapping("/adm")
@CrossOrigin(origins = "*", allowedHeaders = "*")
public class ADMController {

    private ADMService admService;
    private UtilsService utilsService;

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

    @GetMapping("/buscarPedidosAdm")
    public List<AdmPedidoPorStatusResponse> buscarPedidosAdmin(){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/buscarPedidosAdm");
        map.put("fileName", "admController");
        map.put("parametros", "");
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        return admService.buscarPedidosAdmin();
    }

    @GetMapping("/aceitarPedido")
    public void aceitarPedido(@RequestParam Long pedidoId){
        admService.aceitarPedido(pedidoId);
    }

    @GetMapping("/pedidoPronto")
    public void pedidoPronto(@RequestParam Long pedidoId){
        admService.pedidoPronto(pedidoId);
    }

    @GetMapping("/pedidoEntrega")
    public void pedidoEntrega(@RequestParam Long pedidoId){
        admService.pedidoEntrega(pedidoId);
    }

    @GetMapping("/pedidoCancelar")
    public void pedidoCancelar(@RequestParam Long pedidoId){
        admService.pedidoCancelar(pedidoId);
    }

    @GetMapping("/pedidoFinalizar")
    public void pedidoFinalizar(@RequestParam Long pedidoId){
        admService.pedidoFinalizar(pedidoId);
    }

    @GetMapping("/listarProdutosCategorias")
    public ProdutosCategoriasResponse listarProdutosCategorias(){
        return admService.listarProdutosCategorias();
    }


}
