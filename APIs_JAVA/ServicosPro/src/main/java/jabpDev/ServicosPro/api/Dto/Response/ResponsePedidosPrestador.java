package jabpDev.ServicosPro.api.Dto.Response;

import java.time.LocalDate;

public record ResponsePedidosPrestador(
        Long idPedido,
        Boolean prioridade,
        Long idCategoria,
        String categoria,
        String titulo,
        String descricao,
        LocalDate dataPublicacao,
        String endereco,
        String nomeCliente,
        String telefone,
        String fotoCliente,
        Long idCliente,
        Double avalicao
) {
}
