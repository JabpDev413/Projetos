package jabp_dev.Delivery.api.dto.response.entregador;

public record RelatoriosTotaisPedidosEntregador(
        Integer totalAceitos,
        Integer totalRecusados,
        Integer totalEntregados
) {
}
