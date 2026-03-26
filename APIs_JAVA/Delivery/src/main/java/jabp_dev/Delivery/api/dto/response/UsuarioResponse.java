package jabp_dev.Delivery.api.dto.response;

import jabp_dev.Delivery.api.enuns.TipoUsuario;

public record UsuarioResponse(
        Long id,
        String nome,
        String endereco,
        String email,
        String token,
        TipoUsuario tipoUsuario,
        String coordenadas
) {
}
