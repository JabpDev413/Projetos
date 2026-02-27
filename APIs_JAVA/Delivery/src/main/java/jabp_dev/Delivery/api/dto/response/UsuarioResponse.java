package jabp_dev.Delivery.api.dto.response;

public record UsuarioResponse(
        Long id,
        String nome,
        String endereco,
        String email,
        String token
) {
}
