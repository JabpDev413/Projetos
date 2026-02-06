package jabp.dev.gmail.com.innamoratoapi.core.controllers;


import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapio;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapioModalidade;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapioProduto;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseCardapio;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseCardapioProduto;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseModalidades;
import jabp.dev.gmail.com.innamoratoapi.core.services.CardapioServicos;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.List;

@RestController
@RequestMapping("/cardapio")
@AllArgsConstructor
public class CardapioController {

    private CardapioServicos cardapioServicos;

    @GetMapping("/salvar")
    public ResponseEntity<?> cadastrarCardapio(@RequestParam String nome){
        return ResponseEntity.ok(cardapioServicos.cadastrarCardapio(nome));
    }

    @GetMapping("/salvar/modalidade")
    public ResponseEntity<?> cadastrarModalidade(@RequestParam  Long idCardapio,
                                                 @RequestParam String nomeModalidade){
        return ResponseEntity.ok(cardapioServicos.cadastrarModalidade(idCardapio,nomeModalidade));
    }

    @PostMapping("/salvar/produto")
    public ResponseEntity<?> cadastrarProduto(@RequestBody RequestCardapioProduto requestCardapioProduto)throws IOException {
        return ResponseEntity.ok(cardapioServicos.cadastrarProduto(requestCardapioProduto));
    }

    @GetMapping("/buscar/produtos")
    public List<ResponseCardapioProduto> buscarProdutos(){
        return cardapioServicos.buscarProdutos();
    }

    @GetMapping("/buscar")
    public List<ResponseCardapio> buscarCardapios(){
        return cardapioServicos.buscarCardapios();
    }

    @GetMapping("/buscar/modalidades")
    public List<ResponseModalidades> buscarModalidades(){
        return cardapioServicos.buscarModalidades();
    }
}
