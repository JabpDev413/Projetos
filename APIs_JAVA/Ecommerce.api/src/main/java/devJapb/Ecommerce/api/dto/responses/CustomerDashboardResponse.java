package devJapb.Ecommerce.api.dto.responses;

public record CustomerDashboardResponse(
        Long id,
        String name,
        Integer avaliacao,
        Long totalAvaliacoes,
        String tamanhos,
        String cor,
        String description,
        String image,
        Long category,
        Long store,
        String storeName,
        Double preco,
        Double precoPromocao,
        Boolean promocao
) {
}
