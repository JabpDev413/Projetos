package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.request.ClienteCriarPedidoRequest;
import jabp_dev.Delivery.api.dto.request.ClientePedidoRequest;
import jabp_dev.Delivery.api.dto.response.*;
import jabp_dev.Delivery.api.entity.*;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.*;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.*;

@Service
@AllArgsConstructor
public class ClienteService {

    private UsuarioRepository usuarioRepository;
    private PedidoRepository pedidoRepository;
    private PedidoProdutoRepository pedidoProdutoRepository;
    private UtilsService utilsService;
    private MetodosPagamentoRepository metodosPagamentoRepository;
    private ProdutoRepository produtoRepository;
    private FavoritoRepository favoritoRepository;
    private NotificacaoRepository notificacaoRepository;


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

    public List<ClientePedidoProdutoResponse> listarPedidosPorCliente() {

        Usuario usuario = utilsService.getUsuario();

        List<ClientePedidosResponse> lista = pedidoRepository.buscarPedidos(usuario.getId());

        Map<Long, ClientePedidoProdutoResponse> pedidosMap = new LinkedHashMap<>();

        for (ClientePedidosResponse item : lista) {

            ClientePedidoProdutoResponse pedido = pedidosMap.get(item.pedidoId());

            if (pedido == null) {

                pedido = new ClientePedidoProdutoResponse(
                        item.pedidoId(),
                        item.pedidoNumero(),
                        item.pedidoStatus(),
                        item.tempoEstimado(),
                        item.horaEntrega(),
                        item.nomeMotorista(),
                        item.favorito(),
                        item.produtoPreco(),
                        new ArrayList<>()
                );

                pedidosMap.put(item.pedidoId(), pedido);
            }

            PedidoProdutoResponse produto = new PedidoProdutoResponse(
                    item.produtoId(),
                    item.produtoNome(),
                    item.produtosDescricao(),
                    item.quantidade()
            );

            pedido.produtos().add(produto);
        }

        return new ArrayList<>(pedidosMap.values());
    }

    @Transactional
    public void marcarFavorito(Long pedidoId){
        Optional<Pedido> pedido = pedidoRepository.findById(pedidoId);
        if (pedido.isEmpty()){
            throw new ErrorException("Não foi possível adicionar ao favoritos");
        }
        Usuario usuario = utilsService.getUsuario();
        Optional<Favorito> favoritoOptional = favoritoRepository.findByPedidoAndCliente(pedido.get(), usuario);
        if (favoritoOptional.isEmpty()){
            Favorito favorito = Favorito.builder()
                    .favorito(true)
                    .pedido(pedido.get())
                    .cliente(usuario)
                    .build();
            Favorito response = favoritoRepository.save(favorito);
            if (response.getId() < 0){
                throw new ErrorException("Não foi possível adicionar ao favoritos");
            }
        }else{
            favoritoRepository.delete(favoritoOptional.get());
        }
    }

    public List<ClientePedidoProdutoResponse> listarFavoritos(){
        Usuario usuario = utilsService.getUsuario();

        List<ClientePedidosResponse> lista = pedidoRepository.buscarFavoritos(usuario.getId());

        Map<Long, ClientePedidoProdutoResponse> pedidosMap = new LinkedHashMap<>();

        for (ClientePedidosResponse item : lista) {

            ClientePedidoProdutoResponse pedido = pedidosMap.get(item.pedidoId());

            if (pedido == null) {

                pedido = new ClientePedidoProdutoResponse(
                        item.pedidoId(),
                        item.pedidoNumero(),
                        item.pedidoStatus(),
                        item.tempoEstimado(),
                        item.horaEntrega(),
                        item.nomeMotorista(),
                        item.favorito(),
                        item.produtoPreco(),
                        new ArrayList<>()
                );

                pedidosMap.put(item.pedidoId(), pedido);
            }

            PedidoProdutoResponse produto = new PedidoProdutoResponse(
                    item.produtoId(),
                    item.produtoNome(),
                    item.produtosDescricao(),
                    item.quantidade()
            );

            pedido.produtos().add(produto);
        }

        return new ArrayList<>(pedidosMap.values());
    }

    @Transactional
    public void refazerPedido(Long pedidoId){
        Usuario usuario = utilsService.getUsuario();
        Optional<Pedido> pedidoOptional = pedidoRepository.findByIdAndCliente(pedidoId,usuario);
        if(pedidoOptional.isPresent()){
            Pedido pedido = Pedido.builder()
                    .codigo(utilsService.gerarCodigoUnico())
                    .status("Pendente")
                    .statusPagamento("Pendente")
                    .dataCriacao(LocalDateTime.now())
                    .cliente(utilsService.getUsuario())
                    .subTotal(pedidoOptional.get().getSubTotal())
                    .taxaEntrega(pedidoOptional.get().getEntregar() ? pedidoOptional.get().getTaxaEntrega() : 0.0)
                    .troco(0.0)
                    .total(pedidoOptional.get().getTotal())
                    .metodoPagamento(pedidoOptional.get().getMetodoPagamento())
                    .entregar(pedidoOptional.get().getEntregar())
                    .enderecoEntrega(pedidoOptional.get().getEnderecoEntrega())
                    .observacoes(pedidoOptional.get().getObservacoes())
                    .build();
            Pedido response = pedidoRepository.save(pedido);
            if (response.getId() > 0){
                List<PedidoProduto> pedidoProdutosList = pedidoProdutoRepository.findByPedido(pedidoOptional.get());
                for (PedidoProduto item  : pedidoProdutosList){
                    Optional<Produto> produto = produtoRepository.findById(item.getProduto().getId());
                    if (produto.isPresent()){
                        PedidoProduto pedidoProduto = PedidoProduto.builder()
                                .produto(produto.get())
                                .pedido(response)
                                .quantidade(item.getQuantidade())
                                .preco(item.getPreco())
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
    }

    @Transactional
    public UsuarioResponse editarInformacoes(String nome, String endereco, String telefone){
        if (nome.isEmpty()){
            throw new ErrorException("Informe seu nome");
        }
        if (endereco.isEmpty()){
            throw new ErrorException("Informe o endereço");
        }
        if (telefone.isEmpty()){
            throw new ErrorException("Informe o telefone");
        }
        Usuario usuario = utilsService.getUsuario();
        usuario.setNome(nome);
        usuario.setEndereco(endereco);
        usuario.setTelefone(telefone);
        Usuario response = usuarioRepository.save(usuario);
        return new UsuarioResponse(
                response.getId(),
                response.getNome(),
                response.getEndereco(),
                response.getEmail(),
                "",
                response.getTipo(),
                response.getCoordenadas()
        );
    }

    public List<NotificacoesClienteResponse> buscarNotificacoes(){
        Usuario usuario = utilsService.getUsuario();
        return notificacaoRepository.buscarNotificacoes(usuario.getId());
    }

    public List<NotificacoesClienteResponse> visualizarNotificacoes(){
            Usuario usuario = utilsService.getUsuario();
            List<Notificacao> notificacaoOptional = notificacaoRepository.findByUsuarioToAndVisualizadoFalse(usuario);
            List<Notificacao> notificacaoList = new ArrayList<>();
            if (!notificacaoOptional.isEmpty()) {
                for (Notificacao notificacao : notificacaoOptional) {
                    notificacao.setVisualizado(true);
                    notificacaoList.add(notificacao);
                }
                notificacaoRepository.saveAll(notificacaoList);
                return notificacaoOptional.stream()
                        .map(n -> new NotificacoesClienteResponse(
                                n.getPedido().getId() == 0 ? 0 : n.getPedido().getId(),
                                n.getPedido().getStatus(),
                                n.getNotificacao(),
                                n.getVisualizado()
                        )).toList();
            }else{
                return new ArrayList<>();
            }
    }
}