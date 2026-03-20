package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.request.HomeSalvarCategoriasRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarProdutoRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarPromocaoRequest;
import jabp_dev.Delivery.api.dto.request.MetodosPagamentoRequest;
import jabp_dev.Delivery.api.dto.response.UsuarioResponse;
import jabp_dev.Delivery.api.dto.response.adm.*;
import jabp_dev.Delivery.api.service.ADMService;
import jabp_dev.Delivery.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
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

    //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! PRODUTOS !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    @PostMapping("/incluirProduto")
    public void salvarProduto(@RequestBody HomeSalvarProdutoRequest request){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/incluirProduto");
        map.put("fileName", "homeController");
        map.put("parametros", request.nome());
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        admService.salvarProduto(request);
    }

    @GetMapping("/listarProdutosCategorias")
    public ProdutosCategoriasResponse listarProdutosCategorias(){
        return admService.listarProdutosCategorias();
    }

    @PostMapping("/editarProduto")
    public void editarProduto(@RequestBody AdmEditarProdutoRequest request){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/editarProduto");
        map.put("fileName", "admController");
        map.put("parametros", request.id().toString());
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        admService.editarProduto(request);
    }

    @GetMapping("/inativarProduto")
    public void inativarProduto(@RequestParam Long produtoId){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/inativarProduto");
        map.put("fileName", "admController");
        map.put("parametros", produtoId.toString());
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        admService.inativarProduto(produtoId);
    }

    @DeleteMapping("/deletarProduto")
    public void deletarProduto(@RequestParam Long produtoId){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/deletarProduto");
        map.put("fileName", "admController");
        map.put("parametros", produtoId.toString());
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        admService.deletarProduto(produtoId);
    }

    @PostMapping("/incluirPromocao")
    public void salvarPromocao(@RequestBody HomeSalvarPromocaoRequest request){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/incluirPromocao");
        map.put("fileName", "homeController");
        map.put("parametros", request.produto().toString());
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        admService.incluirPromocao(request);
    }

    //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! PEDIDOS !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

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
    public void pedidoPronto(@RequestParam Long pedidoId) throws IOException {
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

    //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! CATEGORIAS !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    @PostMapping("/incluirCategoria")
    public void salvarCategorias(@RequestBody HomeSalvarCategoriasRequest request){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/incluirCategoria");
        map.put("fileName", "homeController");
        map.put("parametros", request.nome());
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        admService.salvarCategorias(request);
    }

    @PostMapping("/editarCategoria")
    public void editarCategorias(@RequestBody HomeSalvarCategoriasRequest request){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/incluirCategoria");
        map.put("fileName", "homeController");
        map.put("parametros", request.nome());
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        admService.editarCategorias(request);
    }
    @GetMapping("/listarCategorias")
    public List<CategoriasResponse> listarCategorias(){
        return admService.listarCategorias();
    }

    //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! PAGAMENTOS !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    @PostMapping("/incluirMetodosPagamentos")
    public void incluirMetodosPagamento(@RequestBody MetodosPagamentoRequest request){
        admService.incluirMetodosPagamento(request);
    }

    @PostMapping("/editarMetodosPagamentos")
    public void editarMetodosPagamento(@RequestBody MetodosPagamentoRequest request){
        admService.editarMetodosPagamento(request);
    }

    @PostMapping("/inativarMetodosPagamentos")
    public void inativarMetodosPagamento(@RequestBody MetodosPagamentoRequest request){
        admService.inativarMetodosPagamento(request);
    }
    @GetMapping("/listarMetodosPagamento")
    public List<AdmMetodosPagamentoResponse> listarMetodosPagamento(){
        return admService.listarMetodosPagamento();
    }

    @PostMapping("/editarInformacoesADM")
    public UsuarioResponse editarInformacoesADM(@RequestBody AdmUsuarioRequest request){
        return admService.editarInformacoesADM(request);
    }


}
