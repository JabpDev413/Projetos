package devJapb.Ecommerce.api.dto.request;

public record UsuarioLoginRequest(
        String email,
        String password
) {
}
