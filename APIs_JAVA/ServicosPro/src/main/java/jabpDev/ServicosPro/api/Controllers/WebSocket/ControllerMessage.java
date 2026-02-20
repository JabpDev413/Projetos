package jabpDev.ServicosPro.api.Controllers.WebSocket;

import jabpDev.ServicosPro.api.Dto.Request.FcmTokenRequest;
import jabpDev.ServicosPro.api.Dto.Request.RequestMessageDto;
import jabpDev.ServicosPro.api.Dto.Response.ResponseConversasDto;
import jabpDev.ServicosPro.api.Dto.Response.ResponseFoto;
import jabpDev.ServicosPro.api.Dto.Response.ResponseMessageDto;
import jabpDev.ServicosPro.api.Entitys.Message;
import jabpDev.ServicosPro.api.Exceptions.CustomExeception.CustomException;
import jabpDev.ServicosPro.api.Services.WebSocket.ServiceMessage;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@AllArgsConstructor
@RequestMapping("/messages")
public class ControllerMessage {

    private ServiceMessage serviceMessage;

    @GetMapping("/buscar")
    public List<ResponseMessageDto> buscarMessages(@RequestParam Long usuarioTo){
        return serviceMessage.buscarMessages(usuarioTo);
    }

    @PostMapping("/salvar")
    public ResponseFoto salvarMessages(@RequestBody RequestMessageDto requestMessageDtos)throws Exception{
        try {
            return serviceMessage.salvarMessages(requestMessageDtos);
        }catch (Exception e){
            System.out.println("Não foi possível salvar as msg no banco: "+e.getMessage());
            throw new CustomException("Erro ao enviar mensagem");
        }
    }

    @PostMapping("/firebase")
    public ResponseEntity<?> registrarTokenFireBase(@RequestBody FcmTokenRequest body){
        serviceMessage.registrarTokenFireBase(body);
        return ResponseEntity.ok().build();
    }

    @GetMapping("/buscar/conversas")
    public List<ResponseConversasDto> buscarTodasConversas(){
        return serviceMessage.buscarTodasConversas();
    }

    @GetMapping("/visualizar/conversas")
    public void visualizarConversa(@RequestParam Long idMessage){
        serviceMessage.visualizarConversa(idMessage);
    }

}
