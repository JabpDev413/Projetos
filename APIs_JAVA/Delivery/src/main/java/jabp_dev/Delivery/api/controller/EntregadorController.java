package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.response.entregador.EntregadorFinalizarPedido;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorPedidoProdutoResponse;
import jabp_dev.Delivery.api.dto.response.entregador.RelatoriosTotaisPedidosEntregador;
import jabp_dev.Delivery.api.service.EntregadorService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@AllArgsConstructor
@RequestMapping("/entregador")
public class EntregadorController {

    private EntregadorService entregadorService;

    @GetMapping("/listarPedidos")
    public List<EntregadorPedidoProdutoResponse> listarPedidos(@RequestParam List<Long> idsPedidos){
        return entregadorService.listarPedidos(idsPedidos);
    }

    @PostMapping("/aceitarEntrega")
    public void aceitarEntrega(@RequestBody List<Long> idsPedidos){
        entregadorService.aceitarEntrega(idsPedidos);
    }

    @PostMapping("/recusarEntrega")
    public void recusarEntrega(@RequestBody List<Long> idsPedidos){
        entregadorService.recusarEntrega(idsPedidos);
    }

    @GetMapping("/pedidosAceitos")
    public List<EntregadorPedidoProdutoResponse> pedidosAceitos(){
        return entregadorService.pedidosAceitos();
    }

    @GetMapping("/pedidosEmRota")
    public List<EntregadorPedidoProdutoResponse> pedidosEmRota(){
        return entregadorService.pedidosEmRota();
    }

    @GetMapping("/pedidosTotais")
    public RelatoriosTotaisPedidosEntregador pedidosTotais(){
        return entregadorService.pedidosEntregadorTotais();
    }

    @PostMapping("/liberarPedido")
    public void liberarPedidos(@RequestBody List<Long> idsPedidos){
        entregadorService.liberarPedidos(idsPedidos);
    }

    @PostMapping("/entregarPedido")
    public void entregarPedido(@RequestBody EntregadorFinalizarPedido pedido){
        entregadorService.entregarPedido(pedido);
    }
}
