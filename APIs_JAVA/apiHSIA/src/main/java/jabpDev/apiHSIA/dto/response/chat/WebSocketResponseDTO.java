package jabpDev.apiHSIA.dto.response.chat;

public record WebSocketResponseDTO(
        Long conversaId,
        Long usuarioId,
        String tipo,            // "USUARIO" ou "IA"
        String conteudo,        // Resposta textual amigável da IA
        String criadoEm,        // Data/Hora formatada para o front
        AnaliseDetalheResponseDTO analise
) {
}
