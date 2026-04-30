package devJapb.Ecommerce.api.dto.responses;

import java.util.List;

public record SellerDashboardResponse(
        Double totalVendas,
        Integer ordensAtivas,
        Integer stockCount,
        Double avaliacao,
        List<SellerSalesDataDto> salesDataDto,
        List<SellerRecentOrderDto> recentOrderDto
) {
}
