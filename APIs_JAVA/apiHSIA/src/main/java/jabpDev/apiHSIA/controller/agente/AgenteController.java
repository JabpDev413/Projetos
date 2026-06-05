package jabpDev.apiHSIA.controller.agente;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import jabpDev.apiHSIA.dto.response.AgenteResponseDto;
import jabpDev.apiHSIA.dto.response.AnaliseIaDto;
import jabpDev.apiHSIA.dto.response.RoutineResponseDto;
import jabpDev.apiHSIA.dto.response.chat.IdentificacaoProgramaDto;
import jabpDev.apiHSIA.entity.CobolRoutineEntity;
import jabpDev.apiHSIA.model.CobolRoutine;
import jabpDev.apiHSIA.service.*;
import jabpDev.apiHSIA.service.agente.AgenteService;
import jabpDev.apiHSIA.utils.UtilsServices;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Service
@AllArgsConstructor
public class AgenteController {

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

    public AgenteResponseDto analizar(String context) throws JsonProcessingException {

        // =========================================
        // 1. BUSCA SEMÂNTICA
        // =========================================

        List<CobolRoutineEntity> similares =
                semanticSearchService.buscar(
                        context
                );

        List<CobolRoutineEntity> relevantesSemanticos =
                similares.stream()

                        .filter(r ->
                                r.getSimilarityScore() != null &&
                                r.getSimilarityScore() != 0.0f
                                        && r.getSimilarityScore() > 0.80f
                        )

                        .toList();

        List<RoutineResponseDto> similaresDto =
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

            CobolRoutineEntity melhor =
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

        String rawFirstCall = agenteService.buscarNomePrograma(context);
        IdentificacaoProgramaDto idPrograma = extrairEConverterJson(rawFirstCall, IdentificacaoProgramaDto.class);

        String programa = idPrograma.nomePrograma() != null ? idPrograma.nomePrograma().trim() : "";
        String titulo = idPrograma.titulo() != null ? idPrograma.titulo().trim() : "Conversa Geral";
        String problema = idPrograma.problema() != null ? idPrograma.problema().trim() : context;

        List<CobolRoutine> rotinas = List.of();


        if (!programa.isEmpty()){
            Optional<Path> arquivo = cobolFileLocatorService.localizarPrograma(
                    programa
            );
            if (arquivo.isPresent()){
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
        }

        // =========================================
        // 3. FALLBACK IA - PASSO 2: Análise profunda do COBOL
        //============================================

        List<CobolRoutine> relevantes =
                cobolFileLocatorService
                        .buscarRotinasRelevantes(
                                rotinas,
                                context
                        );

        AgenteResponseDto respostaIA =
                agenteService.analizar(
                        programa,
                        context,
                        relevantes
                );

        AnaliseIaDto analise = extrairEConverterJson(respostaIA.respostaIA(), AnaliseIaDto.class);

        // =========================================
        // 4. SALVA APRENDIZADO
        // =========================================

        if (!rotinas.isEmpty() && analise.causa() != null) {
            persistenceService.salvarRotinas(
                    rotinas,
                    context,
                    analise.causa(),
                    analise.solucao()
            );
        }

        // =========================================
        // 5. RETORNO
        // =========================================

        StringBuilder descricaoCompilada = new StringBuilder();

        if (analise.causa() != null && !analise.causa().isBlank()) {
            descricaoCompilada.append("### Possível causa:\n\n").append(analise.causa()).append("\n\n");
        }
        if (analise.solucao() != null && !analise.solucao().isBlank()) {
            descricaoCompilada.append("### Solução sugerida:\n\n").append(analise.solucao()).append("\n\n");
        }
        if (analise.analiseTecnica() != null && !analise.analiseTecnica().isBlank()) {
            descricaoCompilada.append("### Análise Técnica:\n\n").append(analise.analiseTecnica()).append("\n");
        }

        // Se não gerou nenhuma análise estruturada (ex: conversa amigável) retorna o problema original formatado
        String respostaFinalTexto = descricaoCompilada.isEmpty() ? problema : descricaoCompilada.toString();

        return new AgenteResponseDto(
                titulo,
                programa,
                problema,
                respostaFinalTexto,
                rotinas.size(),
                respostaIA.rotinas(),
                respostaIA.dependencias()
        );
    }


    /**
     * Extrai de forma blindada um bloco JSON de dentro de qualquer resposta textual da IA.
     * Evita quebras caso a IA adicione textos ou tags markdown adicionais na resposta.
     */
    private <T> T extrairEConverterJson(String rawText, Class<T> clazz) {
        if (rawText == null || rawText.isBlank()) {
            try { return clazz.getDeclaredConstructor().newInstance(); } catch (Exception e) { return null; }
        }
        try {
            // Tenta localizar um bloco JSON válido { ... } usando regex herística
            Pattern pattern = Pattern.compile("\\{.*\\}", Pattern.DOTALL);
            Matcher matcher = pattern.matcher(rawText);
            ObjectMapper objectMapper = new ObjectMapper();
            if (matcher.find()) {
                String cleanJson = matcher.group(0);
                return objectMapper.readValue(cleanJson, clazz);
            }
            // Se falhar, tenta ler o texto cru direto
            return objectMapper.readValue(rawText, clazz);
        } catch (Exception e) {
            System.err.println("Erro ao tentar extrair e converter JSON para " + clazz.getSimpleName() + ": " + e.getMessage());
            try {
                return clazz.getDeclaredConstructor().newInstance();
            } catch (Exception ex) {
                return null;
            }
        }
    }

}
