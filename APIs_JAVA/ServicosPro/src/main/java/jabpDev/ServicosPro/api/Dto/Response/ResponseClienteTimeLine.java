package jabpDev.ServicosPro.api.Dto.Response;

import java.time.LocalDate;

public record ResponseClienteTimeLine(
        String title,
        String categoria,
        String prestador,
        String status,
        LocalDate dataPublicacao,
        LocalDate dataModificacao,
        LocalDate dataFinalizado,
        Long idPrestador
) {
}
