package jabpDev.ServicosPro.api.Dto.Response;

import java.time.LocalDate;

public record ResponseClientePedido(
        Long idPedido,
        String status,
        String categoria,
        String titulo,
        LocalDate data,
        String prestador
) {
}
