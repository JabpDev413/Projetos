package jabp.dev.gmail.com.innamoratoapi.core.services;


import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestCardapioProduto;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.*;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.*;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.*;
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
    private PedidoRepository pedidoRepository;
    private PedidoProdutoRepository pedidoProdutoRepository;
    private MesaRepository mesaRepository;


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

    public List<ResponseCardapioPedidos> buscarPedidos(){
        List<Pedido> pedidos =
                pedidoRepository.findByStatus();

        return pedidos.stream()
                .map(pedido -> {
                    List<ResponseItensPedidos> itens =
                            pedidoProdutoRepository.buscarItensDoPedido(pedido.getId());

                    return new ResponseCardapioPedidos(
                            pedido.getNrPedido(),
                            pedido.getMesa().getMesa(),
                            pedido.getVlTotal(),
                            itens
                    );
                })
                .toList();
    }

    public ResponseEntity<?> cancelarPedido(Long nrPedido,String mesa){
        Optional<Mesa> mesaOptional = mesaRepository.findByMesa(mesa);
        if (mesaOptional.isPresent()){
            Optional<Pedido> pedidoOptional = pedidoRepository.findByIdAndMesa(nrPedido,mesaOptional.get());
            if (pedidoOptional.isPresent()){
                Pedido pedido = pedidoOptional.get();
                pedido.setStatus("Cancelado");
                pedidoRepository.save(pedido);
                return ResponseEntity.ok(201);
            }else{
                throw new CustomException("Pedido não encontrado");
            }
        }else{
            throw new CustomException("Mesa não informada");
        }
    }

    public ResponseEntity<?> entregarPedido(Long nrPedido,String mesa){
        Optional<Mesa> mesaOptional = mesaRepository.findByMesa(mesa);
        if (mesaOptional.isPresent()){
            Optional<Pedido> pedidoOptional = pedidoRepository.findByIdAndMesa(nrPedido,mesaOptional.get());
            if (pedidoOptional.isPresent()){
                Pedido pedido = pedidoOptional.get();
                pedido.setStatus("Entregado");
                pedidoRepository.save(pedido);
                return ResponseEntity.ok(201);
            }else{
                throw new CustomException("Pedido não encontrado");
            }
        }else{
            throw new CustomException("Mesa não informada");
        }
    }

}