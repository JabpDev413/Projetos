package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.response.entregador.EntregadorPedidoProdutoResponse;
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
    public EntregadorPedidoProdutoResponse listarPedidos(@RequestParam Long pedidoId){
        return entregadorService.listarPedidos(pedidoId);
    }

    @PostMapping("/aceitarEntrega")
    public void aceitarEntrega(@RequestBody Long pedidoId){
        entregadorService.aceitarEntrega(pedidoId);
    }
}
