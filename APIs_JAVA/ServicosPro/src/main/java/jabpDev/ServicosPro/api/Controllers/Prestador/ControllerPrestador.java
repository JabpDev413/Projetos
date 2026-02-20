package jabpDev.ServicosPro.api.Controllers.Prestador;


import jabpDev.ServicosPro.api.Dto.Request.RequestFinalizarServico;
import jabpDev.ServicosPro.api.Dto.Response.ResponseClientePedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponsePedidosPrestador;
import jabpDev.ServicosPro.api.Dto.Response.ResponsePrestadorPedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponseUsuarioPrestador;
import jabpDev.ServicosPro.api.Services.Prestador.ServicePrestador;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@AllArgsConstructor
@RequestMapping("/prestador")
public class ControllerPrestador {

    private ServicePrestador servicePrestador;

    @GetMapping("/buscar/categoria")
    public List<ResponseUsuarioPrestador> buscarPrestadorPorCategoria(@RequestParam Long categoriaId){
        return servicePrestador.buscarPrestadorPorCategoria(categoriaId);
    }

    @GetMapping("/buscar/pedidos")
    public List<ResponsePedidosPrestador> buscarPedidosProPrestador(){
        return servicePrestador.buscarPedidosProPrestador();
    }

    @GetMapping("/aceitar/pedido")
    public ResponseEntity<?> aceitarPedido(@RequestParam Long idPedido){
        return servicePrestador.aceitarPedido(idPedido);
    }

    @GetMapping("/search/services")
    public List<ResponsePrestadorPedido> buscarPedidosCliente(@RequestParam String status){
        return servicePrestador.buscarPedidosCliente(status);
    }

    @GetMapping("/cancelar/services")
    public ResponseEntity<?> cancelarPedidoServico(@RequestParam Long idPedido){
        return servicePrestador.cancelarPedidoServico(idPedido);
    }

    @PostMapping("/finalizar")
    public void finalizar(@RequestBody RequestFinalizarServico requestFinalizarServico){
        servicePrestador.finalizar(requestFinalizarServico);
    }
}
