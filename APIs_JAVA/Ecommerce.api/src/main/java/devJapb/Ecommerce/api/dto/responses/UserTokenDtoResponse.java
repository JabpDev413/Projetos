package devJapb.Ecommerce.api.dto.responses;

import devJapb.Ecommerce.api.enuns.RoleEnum;
import jakarta.persistence.Column;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;

public record UserTokenDtoResponse(
        String name,
        RoleEnum role,
        String avatar,
        String email,
        String taxId,
        String token,
        String nameStore,
        Boolean ativeStore,
        String endereco,
        String telefone,
        Boolean alertEmail,
        Boolean alertPushNotification
) {
}
