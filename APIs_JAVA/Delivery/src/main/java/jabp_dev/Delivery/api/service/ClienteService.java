package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.request.ClienteCriarPedidoRequest;
import jabp_dev.Delivery.api.dto.request.ClientePedidoRequest;
import jabp_dev.Delivery.api.dto.response.ClientePedidosResponse;
import jabp_dev.Delivery.api.entity.*;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.*;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@AllArgsConstructor
public class ClienteService {

    private UsuarioRepository usuarioRepository;
    private PedidoRepository pedidoRepository;
    private PedidoProdutoRepository pedidoProdutoRepository;
    private UtilsService utilsService;
    private MetodosPagamentoRepository metodosPagamentoRepository;
    private ProdutoRepository produtoRepository;


    @Transactional
    public void criarPedido(ClientePedidoRequest request) {
        Usuario usuario = utilsService.getUsuario();
        Optional<MetodosPagamento> metodosPagamentoOptional = metodosPagamentoRepository.findById(request.metodoPegamento());
        if (metodosPagamentoOptional.isEmpty()) {
            throw new ErrorException("Informe o método de pagamento.");
        }

        Double total = null;
        if (request.entregar()) {
            total = request.subtotal() + request.taxaEntrega();
        }
        Pedido pedido = Pedido.builder()
                .codigo(utilsService.gerarCodigoUnico())
                .status("Pendente")
                .statusPagamento(metodosPagamentoOptional.get().getMetodo().equals("Pix") ? "Aprovado" : "Pendente")
                .dataCriacao(LocalDateTime.now())
                .cliente(utilsService.getUsuario())
                .subTotal(request.subtotal())
                .taxaEntrega(request.entregar() ? request.taxaEntrega() : 0.0)
                .troco(metodosPagamentoOptional.get().getMetodo().equals("Dinheiro") ? request.troco() : 0.0)
                .total(request.entregar() ? total : request.subtotal())
                .metodoPagamento(metodosPagamentoOptional.get())
                .entregar(request.entregar())
                .enderecoEntrega(request.entregar() ? request.endereco() : null)
                .observacoes(request.observacoes())
                .build();
        Pedido response = pedidoRepository.save(pedido);
        if (response.getId() > 0){
            for (ClienteCriarPedidoRequest item  : request.sacola()){
                Optional<Produto> produto = produtoRepository.findById(item.produtoId());
                if (produto.isPresent()){
                    PedidoProduto pedidoProduto = PedidoProduto.builder()
                            .produto(produto.get())
                            .pedido(response)
                            .quantidade(item.quantidade())
                            .preco(item.preco())
                            .build();
                    PedidoProduto responsePedidoProduto = pedidoProdutoRepository.save(pedidoProduto);
                    if (responsePedidoProduto.getId() < 0){
                        throw new ErrorException("Não foi possível realizar seu pedido.\nProblemas de conexão.");
                    }else{
                        System.out.println("gravou pp");
                    }
                }
            }
        }
    }

    public List<ClientePedidosResponse> listarPedidosPorCliente(){
        Usuario usuario = utilsService.getUsuario();
        return pedidoRepository.buscarPedidos(usuario.getId());
    }
}