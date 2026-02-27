package jabp_dev.Delivery.api.dto.request;

public record UsuarioRequest(
        String nome,
        String email,
        String telefone,
        String endereco,
        String coordenadas,
        String senha,
        Boolean whatsapp
) {
}
