package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.request.HomeSalvarCategoriasRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarProdutoRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarPromocaoRequest;
import jabp_dev.Delivery.api.dto.request.MetodosPagamentoRequest;
import jabp_dev.Delivery.api.entity.*;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@AllArgsConstructor
public class ADMService {

    private PedidoRepository pedidoRepository;

//    @Transactional
//    public void salvarProduto(HomeSalvarProdutoRequest request) {
//        Optional<Categoria> categoriaOptional = categoriaRepository.findById(request.categoria());
//        Categoria categoria = categoriaOptional.orElse(null);
//        Produto produto = Produto.builder()
//                .nome(request.nome())
//                .descricao(request.descricao())
//                .image(request.image())
//                .quantidade(request.quantidade())
//                .categoria(categoria)
//                .preco(request.preco())
//                .um(request.um())
//                .ativo(request.ativo())
//                .build();
//        Produto response = produtoRepository.save(produto);
//        if (response.getId() < 0) {
//            throw new ErrorException("Não foi possível incluir esse produto.");
//        }
//    }
//
//    @Transactional
//    public void salvarCategorias(HomeSalvarCategoriasRequest request){
//        if (request.nome().isEmpty()){
//            throw new ErrorException("Informe o nome da categoria.");
//        }
//        Optional<Categoria> categoriaOptional = categoriaRepository.findByNome(request.nome());
//        if (categoriaOptional.isPresent()){
//            throw new ErrorException("Categoria já existe.");
//        }
//        Categoria categoria = Categoria.builder()
//                .nome(request.nome())
//                .build();
//        Categoria response = categoriaRepository.save(categoria);
//        if (response.getId() < 0 ){
//            throw new ErrorException("Não foi possível incluir essa categoria.");
//        }
//    }
//
//    @Transactional
//    public void incluirPromocao(HomeSalvarPromocaoRequest request){
//        Optional<Produto> produtoOptional = produtoRepository.findById(request.produto());
//        if (!produtoOptional.get().getAtivo()){
//            throw new ErrorException("Produto inativo, não é possível incluir a promoção.");
//        }
//        Optional<Produto> produtoAdicionalOptional = produtoRepository.findById(request.produtoAdicional());
//        if (!produtoAdicionalOptional.get().getAtivo()){
//            throw new ErrorException("Produto adicional inativo, não é possível incluir a promoção.");
//        }
//        Promocoes promocoes = Promocoes.builder()
//                .produto(produtoOptional.get())
//                .preco(request.preco())
//                .ativa(true)
//                .adicional(produtoAdicionalOptional.get())
//                .build();
//        Promocoes response = promocoesRepository.save(promocoes);
//        if (response.getId() < 0 ){
//            throw new ErrorException("Não foi possível incluir a promoção.");
//        }
//    }

//    @Transactional
//    public void incluirMetodosPagamento(MetodosPagamentoRequest request){
//        Optional<MetodosPagamento> metodosPagamentoOptional = metodosPagamentoRepository.findByMetodo(request.nome());
//        if (metodosPagamentoOptional.isPresent()){
//            throw new ErrorException("Metodo de pagamento já cadastrado");
//        }
//        MetodosPagamento metodosPagamento = MetodosPagamento.builder()
//                .metodo(request.nome())
//                .build();
//        MetodosPagamento response = metodosPagamentoRepository.save(metodosPagamento);
//        if (response.getId() < 0){
//            throw new ErrorException("Não foi possível incluir esse método de pagamento");
//        }
//    }

    @Transactional
    public void aceitarPedido(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDataCofirmacao(LocalDateTime.now());
        pedido.setStatus("Preparo");
        pedido.setTempoEstimado("00:45");
        pedido.setDateSaida(LocalDateTime.now().plusMinutes(45));
        pedidoRepository.save(pedido);
    }
}
