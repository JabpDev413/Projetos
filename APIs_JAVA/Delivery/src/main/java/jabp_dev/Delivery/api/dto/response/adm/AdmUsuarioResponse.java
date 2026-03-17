package jabp_dev.Delivery.api.dto.response.adm;

public record AdmUsuarioResponse(
        Long id,
        String nome,
        String email,
        String foto,
        String endereco,
        String telefone,
        String coordenadas,
        String senha,
        Boolean whatsapp,
        String rool
) {
}
