package jabpDev.apiIA.controller;


import jabpDev.apiIA.dto.response.chat.ConversaResponseDTO;
import jabpDev.apiIA.exception.ErrorException;
import jabpDev.apiIA.service.AgenteService;
import jabpDev.apiIA.service.chat.ChatService;
import lombok.AllArgsConstructor;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/conversa")
@AllArgsConstructor
public class ChatController {

    private ChatService chatService;

    @PostMapping("/nova")
    public ConversaResponseDTO novaConversa() throws Exception{
        try {
            return chatService.novaConversa();
        } catch (Exception e) {
            throw new ErrorException(e.getMessage());
        }
    }
}
