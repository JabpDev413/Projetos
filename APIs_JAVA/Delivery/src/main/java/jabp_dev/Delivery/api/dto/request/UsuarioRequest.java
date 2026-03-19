package jabp_dev.Delivery.api.dto.request;

import jabp_dev.Delivery.api.enuns.TipoUsuario;

public record UsuarioRequest(
        String nome,
        String email,
        String telefone,
        String endereco,
        String coordenadas,
        String senha,
        Boolean whatsapp,
        TipoUsuario tipoUsuario
) {
}
