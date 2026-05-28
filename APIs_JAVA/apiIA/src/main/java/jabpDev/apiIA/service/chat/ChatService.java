package jabpDev.apiIA.service.chat;

import jabpDev.apiIA.dto.response.chat.ConversaResponseDTO;
import jabpDev.apiIA.dto.response.chat.MessageResponseDTO;
import jabpDev.apiIA.entity.Conversa;
import jabpDev.apiIA.entity.Mensagem;
import jabpDev.apiIA.entity.Usuario;
import jabpDev.apiIA.exception.ErrorException;
import jabpDev.apiIA.repository.ConversaRepository;
import jabpDev.apiIA.repository.MensagemRepository;
import jabpDev.apiIA.repository.UsuarioRepository;
import jabpDev.apiIA.service.AgenteService;
import jabpDev.apiIA.utils.UtilsServices;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

@Service
@AllArgsConstructor
public class ChatService {

    private ConversaRepository conversaRepository;
    private MensagemRepository mensagemRepository;
    private UsuarioRepository usuarioRepository;
    private UtilsServices utilsServices;
    private AgenteService agenteService;


    @Transactional
    public ConversaResponseDTO novaConversa() throws Exception{
        try {
            Usuario usuario = utilsServices.getUsuario();
            Conversa novaConversa = Conversa.builder()
                    .titulo("")
                    .programa("")
                    .usuario(usuario)
                    .criadoEm(LocalDateTime.now())
                    .build();
            Conversa conversa = conversaRepository.save(novaConversa);
            if (conversa.getId() > 0){
                Mensagem novoMensagem = Mensagem.builder()
                        .conversa(conversa)
                        .tipo("IA")
                        .conteudo("Nova conversa")
                        .criadoEm(LocalDateTime.now())
                        .build();
                Mensagem mensagem =  mensagemRepository.save(novoMensagem);
                String dataConversa = conversa.getCriadoEm().format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
                String horaConversa = conversa.getCriadoEm().format(DateTimeFormatter.ofPattern("HH:mm:ss"));
                String dataMessage = conversa.getCriadoEm().format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
                String horaMessage = conversa.getCriadoEm().format(DateTimeFormatter.ofPattern("HH:mm:ss"));
                List<MessageResponseDTO> message = new ArrayList<>();
                message.add(new MessageResponseDTO(
                        mensagem.getId(),
                        mensagem.getTipo(),
                        mensagem.getConteudo(),
                        dataMessage,
                        horaMessage
                ));

                return new ConversaResponseDTO(
                        conversa.getId(),
                        usuario.getId(),
                        conversa.getTitulo(),
                        dataConversa,
                        horaConversa,
                        message
                        );
            }else{
                throw new ErrorException("Não foi possível iniciar a conversa");
            }

        } catch (RuntimeException e) {
            System.err.println("Erro na novoConversa: " + e.getMessage());
            throw new ErrorException("Não foi possível iniciar a conversa");
        }
    }
}
