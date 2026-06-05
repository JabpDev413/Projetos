package jabpDev.apiIA.service;


import jabpDev.apiIA.dto.response.AgenteResponseDto;
import jabpDev.apiIA.dto.response.ProgramaDependeciaDto;
import jabpDev.apiIA.dto.response.RoutineResponseDto;
import jabpDev.apiIA.model.CobolRoutine;
import lombok.AllArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

@Service
public class AgenteService {

    private final ChatClient chatClient;
    private final CobolDependenciaSerivce cobolDependenciaService;
    private final CobolFileLocatorService cobolFileLocatorService;
    private final CobolParseService parserService;


    public AgenteService(ChatClient.Builder builder,
                         CobolDependenciaSerivce cobolDependenciaService,
                         CobolFileLocatorService cobolFileLocatorService,
                         CobolParseService parserService
    ) {
        this.chatClient = builder.build();
        this.cobolDependenciaService = cobolDependenciaService;
        this.cobolFileLocatorService = cobolFileLocatorService;
        this.parserService = parserService;
    }


    public String buscarNomePrograma(String pergunta){
        return chatClient
                .prompt()
                .system("""
                        Você é um especialista em análise de sistemas e atendimento ao usuário.
                        
                         Quando o usuário enviar problemas técnicos, logs, erros, COBOL ou sistemas:
                        
                         * analise o contexto
                         * identifique nome do programa
                         * gere título
                         * identifique problema
                        
                         Quando o usuário enviar conversa normal:
                        
                         * responda naturalmente
                         * seja amigável
                        
                         RETORNE SEMPRE JSON VÁLIDO.
                        
                         Formato obrigatório:
                        
                         {
                         "nomePrograma": "",
                         "titulo": "",
                         "problema": "",
                         }
                        
                         Se for conversa normal:
                        
                         * preencha apenas:
                        
                           * titulo
                           * problema
                        
                         Exemplo:
                        
                         Usuário:
                         "Olá"
                        
                         Resposta:
                         {
                         "titulo": "CHAT",
                         "problema": "Olá! Como posso ajudar você hoje?"
                         }
                        
                         Usuário:
                         "Erro no programa FAT001"
                        
                         Resposta:
                         {
                         "nomePrograma": "FAT001",
                         "titulo": "Erro no faturamento",
                         "problema": "Falha ao processar faturamento"
                         }
                        
                        """)
                .user("""
                        CONTEXTO:

                        %s
                        """.formatted(pergunta))
                .call()
                .content();
    }
    
    public AgenteResponseDto analizar(String programa, String problema, List<CobolRoutine> rotinas){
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
                "",
                programa,
                problema,
                respostaIA,
                rotinas.size(),
                routines,
                dependencias
        );
    }

}
