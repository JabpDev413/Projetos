package jabpDev.apiHSIA.dto.response;

import java.util.List;

public record AgenteResponseDto(
        String titulo,
        String programa,
        String problema,
        String respostaIA,
        Integer totalRotinasAnalisadas,
        List<RoutineResponseDto> rotinas,
        List<ProgramaDependeciaDto> dependencias
) {
}
