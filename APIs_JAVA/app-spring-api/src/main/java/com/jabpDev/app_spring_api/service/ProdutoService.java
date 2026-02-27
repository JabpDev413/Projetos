package com.jabpDev.app_spring_api.service;

import com.jabpDev.app_spring_api.entity.Produto;
import com.jabpDev.app_spring_api.exceptions.RecursoNaoEncontradoException;
import com.jabpDev.app_spring_api.repository.ProdutoRepository;
import lombok.AllArgsConstructor;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

import javax.swing.text.html.Option;
import java.util.List;
import java.util.Objects;
import java.util.Optional;

@Service
@AllArgsConstructor
public class ProdutoService {
    private ProdutoRepository produtoRepository;

    public List<Produto> listarProdutos(){
        return produtoRepository.findAll();
    }

    public Produto buscarPorId(Long id){
        return produtoRepository.findById(id).orElseThrow(()-> new RecursoNaoEncontradoException("Produto " + id +" não encontrado"));
    }

    public Produto salvarProduto(Produto produto){
        return produtoRepository.save(produto);
    }

    public void deletarProduto(Long id){
        if (!produtoRepository.existsById(id)){
            throw new RecursoNaoEncontradoException("Produto " + id + " não encontrado");
        }
        produtoRepository.deleteById(id);
    }

    public String testarContext(){
        return Objects.requireNonNull(SecurityContextHolder.getContext().getAuthentication()).getName();
    }
}
