package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.request.ClienteCriarPedidoRequest;
import jabp_dev.Delivery.api.dto.request.ClientePedidoRequest;
import jabp_dev.Delivery.api.dto.response.ClientePedidoProdutoResponse;
import jabp_dev.Delivery.api.dto.response.ClientePedidosResponse;
import jabp_dev.Delivery.api.dto.response.NotificacoesClienteResponse;
import jabp_dev.Delivery.api.dto.response.UsuarioResponse;
import jabp_dev.Delivery.api.service.ClienteService;
import jabp_dev.Delivery.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@AllArgsConstructor
@RequestMapping("/cliente")
public class ClienteController {

    private ClienteService clienteService;
    private UtilsService utilsService;


    @PostMapping("/criarPedido")
    public void criarPedido(@RequestBody ClientePedidoRequest request){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/criarPedido");
        map.put("fileName", "clienteController");
        map.put("parametros", request.toString());
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        clienteService.criarPedido(request);
    }

    @GetMapping("/listarPedidos")
    public List<ClientePedidoProdutoResponse> listarPedidosPorCliente(){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/listarPedido");
        map.put("fileName", "clienteController");
        map.put("parametros", "");
        map.put("usuario", utilsService.getUsuario());
        return clienteService.listarPedidosPorCliente();
    }

    @GetMapping("/marcarFavorito")
    public void marcarFavorito(@RequestParam Long pedidoId){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/marcarFavorito");
        map.put("fileName", "clienteController");
        map.put("parametros", pedidoId);
        map.put("usuario", utilsService.getUsuario());
        clienteService.marcarFavorito(pedidoId);
    }

    @GetMapping("/listarFavoritos")
    public List<ClientePedidoProdutoResponse> listarFavoritos(){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/listarFavoritos");
        map.put("fileName", "clienteController");
        map.put("parametros", "");
        map.put("usuario", utilsService.getUsuario());
        return clienteService.listarFavoritos();
    }

    @GetMapping("/refazerPedido")
    public void refazerPedido(@RequestParam Long pedidoId){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/refazerPedido");
        map.put("fileName", "clienteController");
        map.put("parametros", pedidoId);
        map.put("usuario", utilsService.getUsuario());
        clienteService.refazerPedido(pedidoId);
    }

    @GetMapping("/editarInformacoes")
    public UsuarioResponse editarInformacoes(@RequestParam String nome, String endereco, String telefone){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/editarInformacoes");
        map.put("fileName", "clienteController");
        map.put("parametros", "nome: " + nome + "endereco: " + endereco + "telefone: " + telefone);
        map.put("usuario", utilsService.getUsuario());
        return clienteService.editarInformacoes(nome,endereco,telefone);
    }

    @GetMapping("/buscarNotificacoes")
    public List<NotificacoesClienteResponse> buscarNotificacoes(){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/editarInformacoes");
        map.put("fileName", "clienteController");
        map.put("parametros", "");
        map.put("usuario", utilsService.getUsuario());
        return clienteService.buscarNotificacoes();
    }

    @PostMapping("/visualizarNotificacoes")
    public List<NotificacoesClienteResponse> visualizarNotificacoes(){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/visualizarNotificacoes");
        map.put("fileName", "clienteController");
        map.put("parametros", "");
        map.put("usuario", utilsService.getUsuario());
        return clienteService.visualizarNotificacoes();
    }
}
