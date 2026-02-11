package jabp.dev.gmail.com.innamoratoapi.core.DTO.Response;

import java.util.List;

public record ResponseCardapioPedidos(
        Long nrPedido,
        String mesa,
        Float vlTotal,
        List<ResponseItensPedidos> itens
) {
}
