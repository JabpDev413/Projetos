package jabpDev.ServicosPro.api.Dto.Request;

public record RequestClienteCriarPedido(
        Long idCategoria,
        String titulo,
        String descricao,
        String endereco,
        Boolean prioridade
) {
}
