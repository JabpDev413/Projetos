package jabp_dev.Delivery.api.dto.response;

import jabp_dev.Delivery.api.entity.Produto;

import java.time.LocalDateTime;
import java.util.List;

public record ClientePedidoProdutoResponse(
        Long pedidoId,
        Long pedidoNumero,
        String pedidoStatus,
        String tempoEstimado,
        LocalDateTime horaEntrega,
        String nomeMotorista,
        Boolean favorito,
        Double produtoPreco,
        List<PedidoProdutoResponse> produtos

) {
}
