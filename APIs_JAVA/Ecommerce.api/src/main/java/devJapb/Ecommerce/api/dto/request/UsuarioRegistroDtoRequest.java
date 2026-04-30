package devJapb.Ecommerce.api.dto.request;

import devJapb.Ecommerce.api.enuns.RoleEnum;
import jakarta.persistence.Column;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;

public record UsuarioRegistroDtoRequest(
        String name,
        Boolean role,
        String avatar,
        String email,
        String password,
        String taxId,
        String nomeLoja,
        String endereco,
        String telefone,
        Boolean alertEmail,
        Boolean alertPushNotification
) {
}
