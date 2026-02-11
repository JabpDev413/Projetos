package jabp.dev.gmail.com.innamoratoapi.core.controllers;

import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.*;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Mesa;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Modalidade;
import jabp.dev.gmail.com.innamoratoapi.core.services.ClienteServico;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/cliente")
@AllArgsConstructor
public class ClienteController {
    private ClienteServico clienteServico;

    @GetMapping("/buscar/modalidades")
    public List<ResponseModalidadesCliente> buscarModalidadesCliente(){
        return clienteServico.buscarModalidadesCliente();
    }

    @GetMapping("/buscar/produtos/modalidade")
    public List<ResponseProdutoCliente> buscarProdutosModalidadesCliente(@RequestParam Long idModalidade){
        return clienteServico.buscarProdutosModalidadesCliente(idModalidade);
    }

    @GetMapping("/buscar/nrPedido")
    public List<ResponseNrPedidoCliente> buscarNrPedidoCliente(@RequestParam String mesa){
        return clienteServico.buscarNrPedidoCliente(mesa);
    }

    @GetMapping("/salvar/mesa")
    public ResponseTokenCliente salvarMesa(@RequestParam String mesa){
        return clienteServico.salvarMesa(mesa);
    }
}
