package jabpDev.apiIA.service;


import jabpDev.apiIA.dto.response.AgenteResponseDto;
import jabpDev.apiIA.dto.response.RoutineResponseDto;
import jabpDev.apiIA.model.CobolRoutine;
import lombok.AllArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AgenteService {

    private final ChatClient chatClient;
    private final CobolDependenciaSerivce cobolDependenciaService;


    public AgenteService(ChatClient.Builder builder, CobolDependenciaSerivce cobolDependenciaService) {
        this.chatClient = builder.build();
        this.cobolDependenciaService = cobolDependenciaService;
    }


    public String pergunta(String contexto, String pergunta){
        return chatClient
                .prompt()
                .system("""
                        Você é um especialista em análise de sistemas legados.
                        Responda baseado no contexto enviado.
                        """)
                .user("""
                        CONTEXTO:
                        
                        %s
                        
                        PERGUNTA:
                        
                        %s
                        """.formatted(contexto, pergunta))
                .call()
                .content();
    }
    
    public AgenteResponseDto analizar(String programa,String problema, List<CobolRoutine> rotinas){
        StringBuilder contexto = new StringBuilder();

        for (CobolRoutine rotina : rotinas) {

            contexto.append("""
                    
                    ROTINA:
                    """);

            contexto.append(rotina.getNomeRotina());

            contexto.append("""

                    
                    CODIGO:
                    """);

            contexto.append(rotina.getCodigo());
        }

        String respostaIA = chatClient
                .prompt()
                .system("""
                        Você é um especialista em sistemas COBOL.
                        
                        Analise o problema informado.
                        
                        Explique:
                        - possível causa
                        - rotina relacionada
                        - análise técnica
                        - possíveis soluções
                        
                        Retorne APENAS JSON válido.
                        
                        Formato:
                        {
                          "descricaoErro": "",
                          "causa": "",
                          "solucao": "",
                          "analiseTecnica": ""
                        }
                        """)
                .user("""
                        PROBLEMA:
                        
                        %s
                        
                        CONTEXTO:
                        
                        %s
                        """.formatted(problema, contexto))
                .call()
                .content();

        List<RoutineResponseDto> routines =
                rotinas.stream()
                        .map(rotina -> {
                           return new RoutineResponseDto(
                                   rotina.getPrograma(),
                                   rotina.getNomeRotina(),
                                   rotina.getCalls(),
                                   rotina.getCopybooks(),
                                   rotina.getTipoRotina()
                           );
                        }).toList();
        var dependencias = cobolDependenciaService.gerarDependencias(rotinas);

        return new AgenteResponseDto(
                programa,
                problema,
                respostaIA,
                rotinas.size(),
                routines,
                dependencias
        );
    }

}
