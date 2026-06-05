package jabpDev.apiIA.agente;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import jabpDev.apiIA.dto.request.PerguntaRequest;
import jabpDev.apiIA.dto.response.AgenteResponseDto;
import jabpDev.apiIA.dto.response.AnaliseIaDto;
import jabpDev.apiIA.dto.response.RoutineResponseDto;
import jabpDev.apiIA.model.CobolRoutine;
import jabpDev.apiIA.service.*;
import jabpDev.apiIA.utils.UtilsServices;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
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
    private final UtilsServices utilsServices;


//    public String executarAgente(PerguntaRequest request) throws Exception {
//        var arquivo = cobolFileLocatorService.localizarPrograma("");
//        if (arquivo.isEmpty()){
//            return "Programa não encontrado";
//        }
//        return Files.readString(arquivo.get());
//    }
//
//    public Object parser(
//            String programa
//    ) throws Exception {
//
//        var arquivo =
//                cobolFileLocatorService.localizarPrograma(programa);
//
//        if (arquivo.isEmpty()) {
//
//            return "Programa nao encontrado";
//        }
//
//        String conteudo =
//                Files.readString(arquivo.get());
//
//        return parserService.processar(conteudo);
//    }

    public AgenteResponseDto analizar(String context) throws Exception {

        // =========================================
        // 1. BUSCA SEMÂNTICA
        // =========================================

        var similares =
                semanticSearchService.buscar(
                        context
                );

        var relevantesSemanticos =
                similares.stream()

                        .filter(r ->
                                r.getSimilarityScore() != 0.0f
                                        && r.getSimilarityScore() > 0.80f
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

                    "",
                    "",

                    context,

                    """
                    Possível causa:
                    
                    %s
                    
                    Solução sugerida:
                    
                    %s
                    """.formatted(
                            melhor.getCausa(),
                            melhor.getSolucao()
                    ),

                    0,

                    similaresDto,

                    List.of()
            );
        }

        // =========================================
        // 3. FALLBACK IA
        // =========================================


        java.util.Optional<Path> arquivo = java.util.Optional.empty();
        String json = agenteService.buscarNomePrograma(context)
                .replace("```json", "")
                .replace("```", "")
                .trim();
        JsonNode node = new ObjectMapper().readTree(json);
        String programa = node.path("nomePrograma").asText();
        String titulo = node.path("titulo").asText();
        String problema = node.path("problema").asText();

        List<CobolRoutine> rotinas = List.of();


        if (!programa.isEmpty()){
            arquivo =
                    cobolFileLocatorService.localizarPrograma(
                            programa
                    );
            try {
                System.out.println("Arquivo: " + arquivo.get());

                String conteudo = utilsServices.lerArquivo(arquivo.get());

                System.out.println("Arquivo lido com sucesso");

                rotinas =
                        parserService.processar(conteudo);
            } catch (IOException e) {
                e.printStackTrace();
                System.err.println("Erro ao ler o arquivo: " + e.getMessage() + " - " + "programa: "+ programa);
                throw new RuntimeException(e.getMessage());
            }
        }

        var relevantes =
                cobolFileLocatorService
                        .buscarRotinasRelevantes(
                                rotinas,
                                context
                        );

        var respostaIA =
                agenteService.analizar(
                        programa,
                        context,
                        relevantes
                );

        String response = respostaIA.respostaIA()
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

                context,

                analise.causa(),

                analise.solucao()
        );

        // =========================================
        // 5. RETORNO
        // =========================================

        StringBuilder descricao = new StringBuilder();

        if (analise.causa() != null && !analise.causa().isBlank()) {
            descricao.append("""
        Possível causa:
        
        %s
        
        """.formatted(analise.causa()));
        }

        if (analise.solucao() != null && !analise.solucao().isBlank()) {
            descricao.append("""
        Solução sugerida:
        
        %s
        """.formatted(analise.solucao()));
        }

        return new AgenteResponseDto(
                titulo,

                programa,

                problema,

                descricao.toString(),

                rotinas.size(),

                respostaIA.rotinas(),

                respostaIA.dependencias()
        );
    }


}
