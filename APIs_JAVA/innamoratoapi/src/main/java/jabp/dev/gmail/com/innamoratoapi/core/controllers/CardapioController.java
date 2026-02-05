package jabp.dev.gmail.com.innamoratoapi.core.controllers;


import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapio;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapioModalidade;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapioProduto;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseCardapioProduto;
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

    @PostMapping("/salvar")
    public ResponseEntity<?> cadastrarCardapio(@RequestBody RequestCardapio requestCardapio){
        return ResponseEntity.ok(cardapioServicos.cadastrarCardapio(requestCardapio));
    }

    @PostMapping("/salvar/modalidade")
    public ResponseEntity<?> cadastrarModalidade(@RequestBody RequestCardapioModalidade modalidade){
        return ResponseEntity.ok(cardapioServicos.cadastrarModalidade(modalidade));
    }

    @PostMapping("/salvar/produto")
    public ResponseEntity<?> cadastrarProduto(@RequestBody RequestCardapioProduto requestCardapioProduto)throws IOException {
        return ResponseEntity.ok(cardapioServicos.cadastrarProduto(requestCardapioProduto));
    }

    @GetMapping("/buscar/produtos")
    public List<ResponseCardapioProduto> buscarProdutos(){
        return cardapioServicos.buscarProdutos();
    }
}
