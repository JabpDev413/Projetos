package jabp.dev.gmail.com.innamoratoapi.core.controllers;


import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapioProduto;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.*;
import jabp.dev.gmail.com.innamoratoapi.core.services.AdminServicos;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.List;

@RestController
@RequestMapping("/cardapio")
@AllArgsConstructor
public class AdminController {

    private AdminServicos adminServicos;

    @GetMapping("/salvar")
    public ResponseEntity<?> cadastrarCardapio(@RequestParam String nome){
        return ResponseEntity.ok(adminServicos.cadastrarCardapio(nome));
    }

    @GetMapping("/salvar/modalidade")
    public ResponseEntity<?> cadastrarModalidade(@RequestParam  Long idCardapio,
                                                 @RequestParam String nomeModalidade){
        return ResponseEntity.ok(adminServicos.cadastrarModalidade(idCardapio,nomeModalidade));
    }

    @PostMapping("/salvar/produto")
    public ResponseEntity<?> cadastrarProduto(@RequestBody RequestCardapioProduto requestCardapioProduto)throws IOException {
        return ResponseEntity.ok(adminServicos.cadastrarProduto(requestCardapioProduto));
    }

//    @GetMapping("/buscar/produtos/modaldiade")
//    public List<ResponseCardapioProdutoModalidade> buscarProdutosModalidade(){
//        return adminServicos.buscarProdutosModalidade();
//    }

    @GetMapping("/buscar")
    public List<ResponseCardapio> buscarCardapios(){
        return adminServicos.buscarCardapios();
    }

    @GetMapping("/buscar/modalidades")
    public List<ResponseModalidades> buscarModalidades(){
        return adminServicos.buscarModalidades();
    }

    @GetMapping("/buscar/produtos")
    public List<ResponseCardapioProduto> buscarProdutos(){
        return adminServicos.buscarProdutos();
    }

    @GetMapping("/inativar/produto")
    public ResponseEntity<?> inativarProduto(@RequestParam Long idProduto){
        return adminServicos.inativarProduto(idProduto);
    }

    @GetMapping("/buscar/pedidos")
    public List<ResponseCardapioPedidos> buscarPedidos(){
        return adminServicos.buscarPedidos();
    }

    @GetMapping("/cancelar/pedido")
    public ResponseEntity<?> cancelarPedido(@RequestParam Long nrPedido,@RequestParam String mesa){
        return adminServicos.cancelarPedido(nrPedido,mesa);
    }

    @GetMapping("/entregar/pedido")
    public ResponseEntity<?> entregarPedido(@RequestParam Long nrPedido,@RequestParam String mesa){
        return adminServicos.entregarPedido(nrPedido,mesa);

    }
}
