package jabp_dev.Delivery.api.controller;

import jabp_dev.Delivery.api.dto.response.entregador.EntregadorPedidoProdutoResponse;
import jabp_dev.Delivery.api.service.EntregadorService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@AllArgsConstructor
@RequestMapping("/entregador")
public class EntregadorController {

    private EntregadorService entregadorService;

    @GetMapping("/listarPedidos")
    public List<EntregadorPedidoProdutoResponse> listarPedidos(){
        return entregadorService.listarPedidos();
    }
}
