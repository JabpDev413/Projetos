package jabpDev.ServicosPro.api.Controllers.Geral;

import jabpDev.ServicosPro.api.Dto.Request.RequestClienteCriarPedido;
import jabpDev.ServicosPro.api.Dto.Request.RequestFinalizarServico;
import jabpDev.ServicosPro.api.Dto.Response.ResponseClientePedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponseClienteTimeLine;
import jabpDev.ServicosPro.api.Dto.Response.ResponseUsuario;
import jabpDev.ServicosPro.api.Services.Geral.ServiceUsuario;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@AllArgsConstructor
@RequestMapping("/user")
public class ControllerUsuario {

    private ServiceUsuario serviceUsuario;

    @GetMapping("/search/info")
    public ResponseUsuario buscarDadosUsuario(){
        return serviceUsuario.buscarDadosUsuario();
    }

    @PostMapping("/cliente/public/service")
    public void clientSalvarServico(@RequestBody RequestClienteCriarPedido body){
        serviceUsuario.clientSalvarServico(body);
    }

    @GetMapping("/cliente/search/services")
    public List<ResponseClientePedido> buscarPedidosCliente(@RequestParam String status){
        return serviceUsuario.buscarPedidosCliente(status);
    }

    @DeleteMapping("/cliente/cancelar/services")
    public ResponseEntity<?> cancelarPedidoServico(@RequestParam Long idPedido){
        return serviceUsuario.cancelarPedidoServico(idPedido);
    }

    @GetMapping("/buscar/timeline")
    public ResponseClienteTimeLine buscarTimeLine(@RequestParam Long idPedido){
        return serviceUsuario.buscarTimeLine(idPedido);
    }

    @PostMapping("/finalizar")
    public void finalizar(@RequestBody RequestFinalizarServico requestFinalizarServico){
        serviceUsuario.finalizar(requestFinalizarServico);
    }
}
