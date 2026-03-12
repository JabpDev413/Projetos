package jabp_dev.Delivery.api.dto.response.adm;

import java.time.LocalDateTime;
import java.util.List;

public record AdmPedidoResponse(
        Long pedidoId,
        Long pedidoNumero,
        LocalDateTime dataCriacao,
        LocalDateTime dataCofirmacao,
        LocalDateTime dataSaida,
        String endereco,
        String nomeMotorista,
        String nomeCliente,
        Double total,
        Double textEntrega,
        List<AdmPedidoProdutoResponse> produtos

) {
}
