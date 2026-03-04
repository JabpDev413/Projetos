package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.request.ClienteCriarPedidoRequest;
import jabp_dev.Delivery.api.dto.request.ClientePedidoRequest;
import jabp_dev.Delivery.api.dto.response.ClientePedidosResponse;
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
        map.put("fileName", "homeController");
        map.put("parametros", "");
        map.put("usuario", utilsService.getUsuario());
        utilsService.gravarLogs(map);
        clienteService.criarPedido(request);
    }

    @GetMapping("/listarPedidos")
    public List<ClientePedidosResponse> listarPedidosPorCliente(){
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("methodName", "/criarPedido");
        map.put("fileName", "homeController");
        map.put("parametros", "");
        map.put("usuario", utilsService.getUsuario());
        return clienteService.listarPedidosPorCliente();
    }
}
