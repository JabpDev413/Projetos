package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.entregador.EntregadorPedidoProdutoResponse;
import jabp_dev.Delivery.api.entity.Pedido;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@AllArgsConstructor
public class EntregadorService {

    private PedidoRepository pedidoRepository;
    private UtilsService utilsService;

    public List<EntregadorPedidoProdutoResponse> listarPedidos(List<Long> idsPedidos){
        return pedidoRepository.buscarPorIdsPedidos(idsPedidos);
    }

    @Transactional
    public void aceitarEntrega(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        if (pedidoOptional.isPresent()){
            Pedido pedido = pedidoOptional.get();
            if (pedido.getEntregador() != null){
                Usuario usuario = utilsService.getUsuario();
                pedido.setEntregador(usuario);
            }
        }
    }
}
