package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.entregador.EntregadorPedidoProdutoResponse;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@AllArgsConstructor
public class EntregadorService {

    private PedidoRepository pedidoRepository;

    public List<EntregadorPedidoProdutoResponse> listarPedidos(){
        return pedidoRepository.buscarPorEntregadorEStatus();
    }
}
