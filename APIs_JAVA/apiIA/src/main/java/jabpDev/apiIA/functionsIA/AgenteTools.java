package jabpDev.apiIA.functionsIA;


import jabpDev.apiIA.entity.CobolRoutineEntity;
import jabpDev.apiIA.repository.CobolRoutineRepository;
import org.springframework.ai.tool.annotation.Tool;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Description;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.function.Function;
import java.util.stream.Collectors;


@Component("buscarChamadoresDoPrograma")
public class AgenteTools {
    private final CobolRoutineRepository cobolRoutineRepository;

    public AgenteTools(CobolRoutineRepository cobolRoutineRepository) {
        this.cobolRoutineRepository = cobolRoutineRepository;
    }

    // --- DEFINIÇÃO DOS RECORDs PARA ENTRADA E SAÍDA DA FERRAMENTA ---

    public record ProgramaChamadoRequest(
            @Description("O nome do programa COBOL que queremos descobrir por quem ele é chamado (ex: SAC4001, NFC2000). Deve ser passado em maiúsculas.")
            String nomePrograma
    ) {}

    public record ProgramaChamadoResponse(
            String programaAlvo,
            List<String> programasChamadores,
            String mensagemResultado
    ) {}

    // --- REGISTRO DA FUNÇÃO COMO UM BEAN DO SPRING AI ---

    @Tool(name = "buscarChamadoresDoPrograma",description = "Busca no banco de dados todas as rotinas e programas COBOL que chamam ou fazem referência a um determinado programa X.")
    public ProgramaChamadoResponse buscarChamadoresDoPrograma(ProgramaChamadoRequest request) {
        String pgmAlvo = request.nomePrograma() != null ? request.nomePrograma().toUpperCase().trim() : "";

        if (pgmAlvo.isEmpty()) {
            return new ProgramaChamadoResponse("", List.of(), "Nenhum programa foi especificado para a busca.");
        }

        // Executa a query nativa de array que criamos no repositório
        List<CobolRoutineEntity> rotinasQueChamam = cobolRoutineRepository.buscarQuemChamaOPrograma(pgmAlvo);

        // Filtra e consolida apenas os nomes dos programas únicos que chamam
        List<String> programasChamadores = rotinasQueChamam.stream()
                .map(CobolRoutineEntity::getPrograma)
                .distinct()
                .collect(Collectors.toList());

        if (programasChamadores.isEmpty()) {
            return new ProgramaChamadoResponse(
                    pgmAlvo,
                    List.of(),
                    "Não foram encontradas rotinas mapeadas no banco que chamem o programa " + pgmAlvo
            );
        }

        return new ProgramaChamadoResponse(
                pgmAlvo,
                programasChamadores,
                "Sucesso! O programa " + pgmAlvo + " é chamado por: " + String.join(", ", programasChamadores)
        );
    }
}
