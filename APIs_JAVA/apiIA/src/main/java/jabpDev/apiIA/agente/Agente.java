package jabpDev.apiIA.agente;

import com.fasterxml.jackson.databind.ObjectMapper;
import jabpDev.apiIA.dto.request.PerguntaRequest;
import jabpDev.apiIA.dto.response.AgenteResponseDto;
import jabpDev.apiIA.dto.response.AnaliseIaDto;
import jabpDev.apiIA.dto.response.RoutineResponseDto;
import jabpDev.apiIA.service.*;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.*;

import java.nio.file.Files;
import java.util.List;

@Service
@AllArgsConstructor
public class Agente {

    private CobolFileLocatorService cobolFileLocatorService;
    private final CobolParseService parserService;
//    private final CobolContextService contextService;
    private final AgenteService agenteService;
    private final CobolPersistenceService persistenceService;
    private final SemanticaBuscarService semanticSearchService;


    public String executarAgente(PerguntaRequest request) throws Exception {
        var arquivo = cobolFileLocatorService.localizarPrograma(request.programa());
        if (arquivo.isEmpty()){
            return "Programa não encontrado";
        }
        return Files.readString(arquivo.get());
    }

    public Object parser(
            String programa
    ) throws Exception {

        var arquivo =
                cobolFileLocatorService.localizarPrograma(programa);

        if (arquivo.isEmpty()) {

            return "Programa nao encontrado";
        }

        String conteudo =
                Files.readString(arquivo.get());

        return parserService.processar(conteudo);
    }

    public AgenteResponseDto analizar(
            PerguntaRequest request
    ) throws Exception {

        var arquivo =
                cobolFileLocatorService.localizarPrograma(
                        request.programa()
                );

        if (arquivo.isEmpty()) {
            throw new RuntimeException(
                    "Programa não encontrado"
            );
        }

        String conteudo =
                Files.readString(arquivo.get());

        var rotinas =
                parserService.processar(conteudo);

        // =========================================
        // 1. BUSCA SEMÂNTICA
        // =========================================

        var similares =
                semanticSearchService.buscar(
                        request.problema()
                );

        var relevantesSemanticos =
                similares.stream()

                        .filter(r ->
                                r.getSimilarityScore() != 0.0f
                                        && r.getSimilarityScore() > 0.55f
                        )

                        .toList();

        similares.forEach(r ->

                System.err.println(
                        r.getNomeRotina()
                                + " -> "
                                + r.getSimilarityScore()
                )
        );

        var similaresDto =
                relevantesSemanticos.stream()

                        .map(r ->
                                new RoutineResponseDto(
                                        r.getPrograma(),
                                        r.getNomeRotina(),
                                        List.of(),
                                        List.of(),
                                        r.getTipoRotina()
                                )
                        )

                        .toList();

        // =========================================
        // 2. SE ENCONTROU NO BANCO
        // =========================================

        if (!similaresDto.isEmpty()) {
            System.err.println("Resposta encontrada no banco (sem uso de IA)");

            var melhor =
                    relevantesSemanticos.getFirst();

            return new AgenteResponseDto(

                    request.programa(),

                    request.problema(),

                    """
                    Possível causa:
                    
                    %s
                    
                    Solução sugerida:
                    
                    %s
                    """.formatted(
                            melhor.getCausa(),
                            melhor.getSolucao()
                    ),

                    rotinas.size(),

                    similaresDto,

                    List.of()
            );
        }

        // =========================================
        // 3. FALLBACK IA
        // =========================================

        var relevantes =
                cobolFileLocatorService
                        .buscarRotinasRelevantes(
                                rotinas,
                                request.problema()
                        );

        var respostaIA =
                agenteService.analizar(
                        request.programa(),
                        request.problema(),
                        relevantes
                );

        String json = respostaIA.respostaIA()
                .replace("```json", "")
                .replace("```", "")
                .trim();

        ObjectMapper mapper = new ObjectMapper();
        AnaliseIaDto analise = mapper.readValue(
                json,
                AnaliseIaDto.class
        );

        // =========================================
        // 4. SALVA APRENDIZADO
        // =========================================

        persistenceService.salvarRotinas(

                rotinas,

                request.problema(),

                analise.causa(),

                analise.solucao()
        );

        // =========================================
        // 5. RETORNO
        // =========================================

        return new AgenteResponseDto(

                request.programa(),

                request.problema(),

                """
                   Possível causa:
                   
                   %s
                   
                   Solução sugerida:
                   
                   %s
                   """.formatted(
                   analise.causa(),
                   analise.solucao()
                ),

                rotinas.size(),

                respostaIA.rotinas(),

                respostaIA.dependencias()
        );
    }


}
