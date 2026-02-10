package jabp.dev.gmail.com.innamoratoapi.core.DTO.Response;

import java.util.List;

public record ResponseNrPedidoCliente(Long nrPedido, List<ResponseItensPedidos> itens ) {
}
