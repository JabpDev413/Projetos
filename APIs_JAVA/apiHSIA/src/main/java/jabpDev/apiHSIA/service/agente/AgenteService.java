package jabpDev.apiHSIA.service.agente;


import jabpDev.apiHSIA.dto.response.AgenteResponseDto;
import jabpDev.apiHSIA.dto.response.RoutineResponseDto;
import jabpDev.apiHSIA.model.CobolRoutine;
import jabpDev.apiHSIA.service.CobolDependenciaSerivce;
import jabpDev.apiHSIA.service.CobolFileLocatorService;
import jabpDev.apiHSIA.service.CobolParseService;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AgenteService {

    private final ChatClient chatClient;
    private final CobolDependenciaSerivce cobolDependenciaService;


    public AgenteService(ChatClient.Builder builder,
                         CobolDependenciaSerivce cobolDependenciaService
    ) {
        this.chatClient = builder.build();
        this.cobolDependenciaService = cobolDependenciaService;
    }


    /**
     * Passo 1: Analisa o input do usuário e extrai a intenção do programa.
     * Prompt otimizado com instruções rígidas de formatação JSON e tratamento amigável.
     */
    public String buscarNomePrograma(String pergunta) {
        return chatClient
                .prompt()
                .system("""
                        Você é um Agente Analista especializado em triagem de problemas de sistemas legados.
                        Sua missão é ler o relato do usuário e extrair o programa COBOL alvo e o problema de forma estruturada.
                        
                        REGRAS RÍGIDAS DE COMPORTAMENTO:
                        1. Se o input for um log de erro, mensagem de sistema ou menção a um código, identifique o provável programa (ex: FAT2001, NFC3020, etc).
                        2. Se for uma conversa informal, amigável ou dúvida geral sem relação direta com erro de programa:
                           - Defina "nomePrograma" como ""
                           - Crie um título amigável como "CHAT" ou "Conversa"
                           - Escreva uma resposta direta, cortês e prestativa no campo "problema".
                        
                        RETORNE EXCLUSIVAMENTE UM OBJETO JSON VÁLIDO. NÃO COMENTE NADA FORA DO JSON.
                        
                        FORMATO OBRIGATÓRIO DA RESPOSTA:
                        {
                          "nomePrograma": "NOME_DO_PROGRAMA_OU_VAZIO",
                          "titulo": "TITULO_CURTO_E_DIRETO_DA_DUVIDA_OU_CHAT",
                          "problema": "RESUMO_DO_PROBLEMA_TECNICO_OU_A_RESPOSTA_AMIGAVEL_DA_CONVERSA"
                        }
                        
                        EXEMPLOS DE RESPOSTA:
                        
                        Entrada: "Olá, bom dia! Como vai?"
                        Resposta:
                        {
                          "nomePrograma": "",
                          "titulo": "CHAT",
                          "problema": "Olá! Bom dia. Como posso te ajudar com os sistemas legados hoje?"
                        }
                        
                        Entrada: "Deu erro de estouro de limite no programa FAT2002 na hora de faturar"
                        Resposta:
                        {
                          "nomePrograma": "FAT2002",
                          "titulo": "Estouro de Limite",
                          "problema": "Ocorreu uma falha por estouro de limite na rotina de faturamento"
                        }
                        """)
                .user("""
                        ENTRADA DO USUÁRIO:
                        --------------------
                        %s
                        --------------------
                        """.formatted(pergunta))
                .call()
                .content();
    }

    /**
     * Passo 2: Analisa profundamente o código-fonte COBOL contra o erro reportado.
     * Prompt estruturado para forçar a IA a fazer engenharia reversa das rotinas e sugerir correções.
     */
    public AgenteResponseDto analizar(String programa, String problema, List<CobolRoutine> rotinas) {
        StringBuilder contextoCodigo = new StringBuilder();

        for (CobolRoutine rotina : rotinas) {
            contextoCodigo.append("\n=== ROTINA: ").append(rotina.getNomeRotina()).append(" ===\n");
            contextoCodigo.append("CÓDIGO:\n").append(rotina.getCodigo()).append("\n");
        }

        String respostaIA = chatClient
                .prompt()
                .system("""
                        Você é um Engenheiro de Software Sênior especialista em Sistemas Legados COBOL.
                        Sua tarefa é analisar o problema relatado comparando-o com o código-fonte das rotinas do programa fornecido.
                        
                        Faça uma análise de engenharia reversa minuciosa e proponha diagnósticos exatos.
                        
                        REGRAS DE RETORNO:
                        - Retorne estritamente um objeto JSON.
                        - Não inclua explicações textuais fora do formato JSON.
                        - Use formatação Markdown (tópicos, negritos, quebras de linha) dentro dos campos de texto do JSON para torná-los legíveis.
                        
                        FORMATO JSON REQUERIDO:
                        {
                          "descricaoErro": "Resumo do comportamento indesejado observado no código.",
                          "causa": "Identificação exata do ponto do código que está gerando a falha (seções, variáveis, lógicas incorretas).",
                          "solucao": "Passo a passo técnico detalhado de como alterar o código COBOL para corrigir o bug de forma permanente.",
                          "analiseTecnica": "Notas técnicas avançadas sobre impactos colaterais e dependências da alteração."
                        }
                        """)
                .user("""
                        INFORMAÇÕES DE ANÁLISE:
                        --------------------------------------------
                        PROGRAMA ALVO: %s
                        PROBLEMA REPORTADO: %s
                        
                        CÓDIGO DAS ROTINAS RELEVANTES:
                        %s
                        --------------------------------------------
                        """.formatted(programa, problema, contextoCodigo.toString()))
                .call()
                .content();

        // Converte as rotinas de domínio para os DTOs de resposta do front
        List<RoutineResponseDto> routines = rotinas.stream()
                .map(rotina -> new RoutineResponseDto(
                        rotina.getPrograma(),
                        rotina.getNomeRotina(),
                        rotina.getCalls(),
                        rotina.getCopybooks(),
                        rotina.getTipoRotina()
                )).toList();

        var dependencias = cobolDependenciaService.gerarDependencias(rotinas);

        return new AgenteResponseDto(
                "",
                programa,
                problema,
                respostaIA, // O JSON de análise será devolvido na descrição para parse posterior no Controller
                rotinas.size(),
                routines,
                dependencias
        );
    }

}
