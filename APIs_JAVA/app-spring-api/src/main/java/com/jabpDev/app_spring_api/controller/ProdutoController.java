package com.jabpDev.app_spring_api.controller;

import com.jabpDev.app_spring_api.entity.Produto;
import com.jabpDev.app_spring_api.exceptions.RecursoNaoEncontradoException;
import com.jabpDev.app_spring_api.service.ProdutoService;
import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@AllArgsConstructor
@RequestMapping("/product")
public class ProdutoController {
    private ProdutoService produtoService;
    
    @GetMapping("/listar")
    public List<Produto> listarProdutos(){
        return produtoService.listarProdutos();
    }
    
    @GetMapping("/buscar/id")
    public ResponseEntity<?> buscarPorId(@RequestParam Long id){
        Produto produto = produtoService.buscarPorId(id);
        return ResponseEntity.ok(produto);
    }
    
    @PostMapping("/salvar")
    public Produto salvarProduto(@RequestBody Produto produto){
        return produtoService.salvarProduto(produto);
    }
    
    @DeleteMapping("/deletar")
    public void deletarProduto(@RequestParam Long id){
        produtoService.deletarProduto(id);
    }

    @GetMapping("/teste")
    public String testarContext(){
        String response = produtoService.testarContext();
        if (response == null){
            throw new RecursoNaoEncontradoException("Usuário não esta no contexto");
        }
        return response;
    }

}
