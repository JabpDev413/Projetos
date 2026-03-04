package jabp_dev.Delivery.api.dto.response;

import java.time.LocalDateTime;
import java.time.LocalTime;

public record ClientePedidosResponse(
        Long pedidoId,
        Long pedidoNumero,
        Long produtoId,
        String produtoNome,
        String produtosDescricao,
        String pedidoStatus,
        Double produtoPreco,
        String tempoEstimado,
        LocalDateTime horaEntrega,
        String nomeMotorista,
        Boolean favorito,
        Integer quantidade
) {
}
