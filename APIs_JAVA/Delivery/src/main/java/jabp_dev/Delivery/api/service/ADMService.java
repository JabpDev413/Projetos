package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.adm.ProdutosResponse;
import jabp_dev.Delivery.api.dto.response.adm.*;
import jabp_dev.Delivery.api.entity.*;
import jabp_dev.Delivery.api.repositorios.CategoriaRepository;
import jabp_dev.Delivery.api.repositorios.PedidoProdutoRepository;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
import jabp_dev.Delivery.api.repositorios.ProdutoRepository;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class ADMService {

    private PedidoRepository pedidoRepository;
    private PedidoProdutoRepository pedidoProdutoRepository;
    private ProdutoRepository produtoRepository;
    private CategoriaRepository categoriaRepository;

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

    public List<AdmPedidoPorStatusResponse> buscarPedidosAdmin(){
        List<String> statusAlvo = List.of("Pendente", "Preparo", "Caminho","Pronto");
        List<Pedido> pedidosDoBanco = pedidoRepository.findByStatus(statusAlvo);

        // Agrupa (o filtro já foi feito no SQL)
        return pedidosDoBanco.stream()
                .collect(Collectors.groupingBy(Pedido::getStatus))
                .entrySet().stream()
                .map(entry -> new AdmPedidoPorStatusResponse(
                        entry.getKey(),
                        convertListPedidos(entry.getValue())
                ))
                .collect(Collectors.toList());
    }

    private List<AdmPedidoResponse> convertListPedidos(List<Pedido> pedido){
        return pedido.stream().map(p -> new AdmPedidoResponse(
                p.getId(),
                p.getCodigo(),
                p.getDataCriacao(),
                p.getDataCofirmacao(),
                p.getDateSaida(),
                p.getEnderecoEntrega(),
                p.getEntregador() != null ? p.getEntregador().getNome() : "Não atribuído",
                p.getCliente().getNome(),
                p.getTotal(),
                p.getTaxaEntrega(),
                convertProdutos(pedidoProdutoRepository.findByPedido(p))
        )).collect(Collectors.toList());
    }

    private List<AdmPedidoProdutoResponse> convertProdutos(List<PedidoProduto> itens) {
        return itens.stream().map(item -> new AdmPedidoProdutoResponse(
                item.getProduto().getId(),
                item.getProduto().getNome(),
                item.getQuantidade(),
                item.getPreco()
        )).collect(Collectors.toList());
    }


    @Transactional
    public void aceitarPedido(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDataCofirmacao(LocalDateTime.now());
        pedido.setStatus("Preparo");
        pedido.setTempoEstimado("00:45");
        pedidoRepository.save(pedido);
    }

    @Transactional
    public void pedidoPronto(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setStatus("Pronto");
        pedidoRepository.save(pedido);
    }

    @Transactional
    public void pedidoEntrega(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDateSaida(LocalDateTime.now());
        pedido.setStatus("Caminho");
        pedidoRepository.save(pedido);
    }

    @Transactional
    public void pedidoFinalizar(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDateSaida(LocalDateTime.now());
        pedido.setStatus("Finalizado");
        pedidoRepository.save(pedido);
    }

    @Transactional
    public void pedidoCancelar(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDateSaida(LocalDateTime.now());
        pedido.setStatus("Cancelado");
        pedidoRepository.save(pedido);
    }

    public ProdutosCategoriasResponse listarProdutosCategorias(){
        List<ProdutosResponse> produtos = produtoRepository.buscarProdutos();
        List<CategoriasResponse> categorias = categoriaRepository.buscarCategorias();

        return new ProdutosCategoriasResponse(
                produtos,
                categorias
        );
    }
}
