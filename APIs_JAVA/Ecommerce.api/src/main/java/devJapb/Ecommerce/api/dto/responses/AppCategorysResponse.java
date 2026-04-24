package devJapb.Ecommerce.api.dto.responses;

import devJapb.Ecommerce.api.enuns.CategoriaEnum;

public record AppCategorysResponse(
        Long id,
        String nome,
        String descricao

) {
}
