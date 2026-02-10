package jabp.dev.gmail.com.innamoratoapi.core.services;


import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapioProduto;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseCardapio;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseCardapioProduto;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseCardapioProdutoModalidade;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseModalidades;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Cardapio;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Modalidade;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Produto;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.CardapioRepository;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.ModalidadeRepository;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.ProdutoRespository;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class AdminServicos {

    private CardapioRepository cardapioRepository;
    private ProdutoRespository produtoRespository;
    private ModalidadeRepository modalidadeRepository;


    @Transactional
    public ResponseEntity<?> cadastrarCardapio (String nome){
        if(nome.isEmpty()){
            throw new CustomException("Informe o nome do cardapio ou descrição");
        }
        Cardapio cardapio = Cardapio.builder()
                .nome(nome)
                .build();
        Cardapio response = cardapioRepository.save(cardapio);
        if (response.getId() < 0){
            throw new CustomException("Erro ao salvar o novo cardapio");
        }else{
            return ResponseEntity.ok(200);
        }
    }

    @Transactional
    public ResponseEntity<?> cadastrarModalidade( Long idCardapio,
                                                  String nomeModalidade){
        if (idCardapio == 0){
            throw new CustomException("Informe em qual cardapio quer salvar a modalidade");
        }
        if (nomeModalidade.isEmpty()){
            throw new CustomException("Informe a descrição da modalidade");
        }

        Optional<Cardapio> cardapio = cardapioRepository.findById(idCardapio);

        Modalidade modalidade = Modalidade.builder()
                .cardapio(cardapio.get())
                .nome(nomeModalidade)
                .build();
        Modalidade response = modalidadeRepository.save(modalidade);
        if (response.getId() < 0){
            throw new CustomException("Não foi possível salvar a modalidade");
        }else{
            return ResponseEntity.ok(200);
        }
    }

    @Transactional
    public ResponseEntity<?> cadastrarProduto(RequestCardapioProduto cardapioProduto)throws IOException{

        try{
            if (cardapioProduto.idModalidade() < 0) {
                throw new CustomException("Informe em qual modalidade quer cadastrar o produto");
            }

            Optional<Modalidade> modalidade = modalidadeRepository.findById(cardapioProduto.idModalidade());

            Produto produto = Produto.builder()
                    .nome(cardapioProduto.nome().isEmpty() ? "" : cardapioProduto.nome())
                    .preco(cardapioProduto.preco() == 0 ? 0 : cardapioProduto.preco())
                    .descricao(cardapioProduto.descricao().isEmpty() ? "" : cardapioProduto.descricao())
                    .foto(cardapioProduto.foto().isEmpty() ? "" : cardapioProduto.foto())
                    .modalidade(modalidade.get())
                    .ativo(true)
                    .build();
            Produto response = produtoRespository.save(produto);
            if (response.getId() < 0) {
                throw new CustomException("Não foi possível salvar o produto");
            } else {
                return ResponseEntity.ok(200);
            }
        }catch (Exception e){
            throw new CustomException("Erro ao gravar produto" + e.getMessage());
        }
    }

    public List<ResponseCardapio> buscarCardapios(){
        return cardapioRepository.findByIdGroupByIdAndNome();
    }

    public List<ResponseModalidades> buscarModalidades(){
        return modalidadeRepository.findByIdGroupByIdAndNome();
    }

    public List<ResponseCardapioProduto> buscarProdutos(){
        List<Produto> produtos = produtoRespository.findAll();
        List<ResponseCardapioProduto> response = produtos.stream()
                .map(a -> {
                    return new ResponseCardapioProduto(
                            a.getId(),
                            a.getNome(),
                            a.getPreco(),
                            a.getDescricao(),
                            a.isAtivo()
                    );
                }).collect(Collectors.toList());
        return response;
    }

    public ResponseEntity<?> inativarProduto(Long idProduto){
        Optional<Produto> produto = produtoRespository.findById(idProduto);
        if (produto.isPresent()){
            Produto reponse = produto.get();
            if (produto.get().isAtivo()){
                reponse.setAtivo(false);
            }else{
                reponse.setAtivo(true);
            }
            System.out.println(reponse.isAtivo());
            produtoRespository.save(reponse);
            return ResponseEntity.ok(200);
        }else{
            throw new CustomException("Produto não encontrado");
        }
    }

}
