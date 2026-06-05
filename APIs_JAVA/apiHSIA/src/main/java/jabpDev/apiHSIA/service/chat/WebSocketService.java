package jabpDev.apiHSIA.service.chat;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import jabpDev.apiHSIA.controller.agente.AgenteController;
import jabpDev.apiHSIA.dto.request.chat.WebSocketRequestDTO;
import jabpDev.apiHSIA.dto.response.AgenteResponseDto;
import jabpDev.apiHSIA.dto.response.chat.AnaliseDetalheResponseDTO;
import jabpDev.apiHSIA.dto.response.chat.ConversaResponseDTO;
import jabpDev.apiHSIA.dto.response.chat.WebSocketResponseDTO;
import jabpDev.apiHSIA.entity.Analise;
import jabpDev.apiHSIA.entity.Conversa;
import jabpDev.apiHSIA.entity.Mensagem;
import jabpDev.apiHSIA.entity.Usuario;
import jabpDev.apiHSIA.exception.ErrorException;
import jabpDev.apiHSIA.repository.AnaliseRepository;
import jabpDev.apiHSIA.repository.ConversaRepository;
import jabpDev.apiHSIA.repository.MensagemRepository;
import jabpDev.apiHSIA.utils.UtilsServices;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.socket.TextMessage;
import org.springframework.web.socket.WebSocketSession;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Service
@AllArgsConstructor
public class WebSocketService {


    private static ConcurrentHashMap<Long, WebSocketSession> usuariosList = new ConcurrentHashMap<>();
    private ChatService chatService;
    private UtilsServices utilsServices;
    private ConversaRepository conversaRepository;
    private MensagemRepository mensagemRepository;
    private AgenteController agenteController;
    private AnaliseRepository analiseRepository;


    public void regitrarSession(Long usuarioId, WebSocketSession socketSession){
        usuariosList.put(usuarioId, socketSession);
    }

    public void removeSession(Long usuarioId){
        usuariosList.remove(usuarioId);
    }

    public void sendMessageIA(WebSocketResponseDTO socketResponseDTO){
        try {
            ConversaResponseDTO conversaResponseDTO = chatService.conversarIa(socketResponseDTO);
            WebSocketSession webSocketSession = usuariosList.get(socketResponseDTO.usuarioId());
            ObjectMapper mapper = new ObjectMapper();
            String json = mapper.writeValueAsString(conversaResponseDTO);
            webSocketSession.sendMessage(new TextMessage(json));
        } catch (IOException e) {
            System.err.println("sendMessageIA 1: " + e.getMessage());
            throw new ErrorException("Não foi possível conversar com a IA");
        } catch (Exception e) {
             System.err.println("sendMessageIA 2: " + e.getMessage());
            throw new ErrorException("Não foi possível conversar com a IA");
        }
    }

    public void processarMensagemUsuario(Usuario usuario, WebSocketRequestDTO socketRequestDTO) throws IOException {
        try{
            LocalDateTime agora = LocalDateTime.now();

            //Busca ou cria a conversa
            Conversa conversa;
            if (socketRequestDTO.conversaId() != null && socketRequestDTO.conversaId() > 0) {
                conversa = conversaRepository.findById(socketRequestDTO.conversaId())
                        .orElseThrow(() -> new ErrorException("Conversa não encontrado"));
            } else {
                conversa = Conversa.builder()
                        .titulo("Analise código cobol")
                        .usuario(usuario)
                        .criadoEm(agora)
                        .build();
                conversa = conversaRepository.save(conversa);
            }

            Mensagem msgUsuario = Mensagem.builder()
                    .conversa(conversa)
                    .tipo("USER")
                    .conteudo(socketRequestDTO.conteudo())
                    .criadoEm(agora)
                    .build();
            mensagemRepository.save(msgUsuario);

            AgenteResponseDto resultadoIA = agenteController.analizar(socketRequestDTO.conteudo());
            if (resultadoIA.programa() != null && !resultadoIA.programa().isBlank()) {
                conversa.setPrograma(resultadoIA.programa());
                if (resultadoIA.titulo() != null && !resultadoIA.titulo().isBlank()) {
                    conversa.setTitulo(resultadoIA.titulo());
                }
                conversaRepository.save(conversa);
            }

            Mensagem msgIa = Mensagem.builder()
                    .conversa(conversa)
                    .tipo("IA")
                    .conteudo(socketRequestDTO.conteudo())
                    .criadoEm(LocalDateTime.now())
                    .build();
            msgIa = mensagemRepository.save(msgIa);


            AnaliseDetalheResponseDTO analiseDetalheResponseDTO = null;
            if (resultadoIA.programa() != null && !resultadoIA.programa().isBlank()) {
                Analise analiseEntity = Analise.builder()
                        .conversa(conversa)
                        .descricaoErro(resultadoIA.problema())
                        .causa(resultadoIA.respostaIA().contains("Possílve causa:") ? resultadoIA.respostaIA() : "Analise via agente")
                        .solucao(resultadoIA.respostaIA())
                        .analiseTecnica("Rotinas processadas: " + resultadoIA.totalRotinasAnalisadas())
                        .origem("Agente IA")
                        .build();
                analiseRepository.save(analiseEntity);

                analiseDetalheResponseDTO = new AnaliseDetalheResponseDTO(
                        resultadoIA.programa(),
                        conversa.getTitulo(),
                        resultadoIA.problema(),
                        resultadoIA.problema(),
                        resultadoIA.respostaIA(),
                        resultadoIA.respostaIA(),
                        "Análise de logs automatizada",
                        resultadoIA.rotinas()
                );
            }

            WebSocketResponseDTO socketResponseDTO = new WebSocketResponseDTO(
                    conversa.getId(),
                    usuario.getId(),
                    "IA",
                    msgIa.getConteudo(),
                    agora.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")),
                    analiseDetalheResponseDTO
            );


            WebSocketSession webSocketSession = usuariosList.get(socketResponseDTO.usuarioId());
            ObjectMapper mapper = new ObjectMapper();
            String json = mapper.writeValueAsString(socketResponseDTO);
            webSocketSession.sendMessage(new TextMessage(json));
        }catch (Exception e) {
            System.err.println("Erro crítico no processarMensagemUsuario: " + e.getMessage());
            e.printStackTrace();
            throw new ErrorException("Falha ao processar resposta do Agente de IA");
        }
    }

    public void enviarErro(String textoErro, Long usuarioId){
        WebSocketSession webSocketSession = usuariosList.get(usuarioId);
        try {
            if (webSocketSession != null && webSocketSession.isOpen()){
                AnaliseDetalheResponseDTO analise = new AnaliseDetalheResponseDTO(
                        "",
                        "",
                        "",
                        "",
                        "",
                        "",
                        "",
                        List.of()
                );
                WebSocketResponseDTO erroDto = new WebSocketResponseDTO(
                        0L, 0L, "ERRO", textoErro, LocalDateTime.now().toString(), analise
                );
                ObjectMapper mapper = new ObjectMapper();
                String json = mapper.writeValueAsString(erroDto);
                webSocketSession.sendMessage(new TextMessage(json));
            }
        }catch (IOException e) {
            System.err.println("Erro ao disparar fallback de erro no socket: " + e.getMessage());
        }
    }
}
