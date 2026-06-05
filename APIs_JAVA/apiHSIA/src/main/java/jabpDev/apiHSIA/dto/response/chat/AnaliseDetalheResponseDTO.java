package jabpDev.apiHSIA.dto.response.chat;

import jabpDev.apiHSIA.dto.response.RoutineResponseDto;

import java.util.List;

public record AnaliseDetalheResponseDTO(
        String programa,
        String titulo,
        String problema,
        String descricaoErro,
        String causa,
        String solucao,
        String analiseTecnica,
        List<RoutineResponseDto> rotinas_afetadas
) {
}
