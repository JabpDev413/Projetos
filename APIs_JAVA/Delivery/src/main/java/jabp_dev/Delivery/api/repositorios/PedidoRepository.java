package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.dto.response.ClientePedidosResponse;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorPedidoProdutoResponse;
import jabp_dev.Delivery.api.dto.response.entregador.RelatoriosTotaisPedidosEntregador;
import jabp_dev.Delivery.api.entity.Pedido;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.enuns.StatusPedido;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PedidoRepository extends JpaRepository<Pedido,Long> {

    boolean existsByCodigo(Long codigo);

    @Query(value = """
            select
            p.id as pedidoId,
            p.codigo as pedidoNumero,
            pd.id as produtoId,
            pd.nome as produtoNome,
            pd.descricao as produtoDescricao,
            p.status as pedidoStatus,
            p.total as produtoPreco,
            p.tempo_Estimado as tempoEstimado,
            p.data_saida as horaEntrega,
            pr.nome as nomeMotorista,
            COALESCE(f.favorito, false) as favorito,
            pp.quantidade as quantidade
            FROM Pedido_na p
            LEFT JOIN Pedido_Produto_na pp ON p.id = pp.pedido
            LEFT JOIN Usuario_na u ON p.cliente = u.id
            LEFT JOIN Usuario_na pr ON p.entregador = pr.id
            LEFT JOIN Favorito_na f ON p.id = f.pedido AND f.cliente = u.id
            LEFT JOIN Produto_na pd ON pp.produto = pd.id
            WHERE p.cliente = :clienteId
            """,nativeQuery = true)
    List<ClientePedidosResponse> buscarPedidos(Long clienteId);

    @Query(value = """
            select
            p.id as pedidoId,
            p.codigo as pedidoNumero,
            pd.id as produtoId,
            pd.nome as produtoNome,
            pd.descricao as produtoDescricao,
            p.status as pedidoStatus,
            p.total as produtoPreco,
            p.tempo_Estimado as tempoEstimado,
            p.data_saida as horaEntrega,
            pr.nome as nomeMotorista,
            f.favorito as favorito,
            pp.quantidade as quantidade
            FROM Pedido_na p
            LEFT JOIN Pedido_Produto_na pp ON p.id = pp.pedido
            LEFT JOIN Usuario_na u ON p.cliente = u.id
            LEFT JOIN Usuario_na pr ON p.entregador = pr.id
            LEFT JOIN Favorito_na f ON p.id = f.pedido AND f.cliente = u.id
            LEFT JOIN Produto_na pd ON pp.produto = pd.id
            WHERE p.cliente = :clienteId AND f.favorito = TRUE
            """,nativeQuery = true)
    List<ClientePedidosResponse> buscarFavoritos(Long clienteId);

    Optional<Pedido> findByIdAndCliente(Long pedidoId, Usuario cliente);

    @Query(value = """
            SELECT
            p.*
            FROM Pedido_na p
            WHERE p.status IN :statusLista
            """,nativeQuery = true)
    List<Pedido> findByStatus(List<String> statusLista);

    Optional<Pedido> findByCliente(Usuario cliente);

    Optional<Pedido> findTopByClienteOrderByIdDesc(Usuario cliente);

    @Query(value = """
            select
            p.id as id,
            p.codigo as codigo,
            p.total as valor,
            u.nome as cliente,
            count(pp.id) as quantidadeItens,
            p.status as status,
            p.endereco_entrega as endereco,
            p.taxa_entrega as taxaEntrega,
            u.coordenadas as coordenadas
            FROM pedido_na p
            LEFT JOIN Usuario_na u ON p.cliente = u.id
            LEFT JOIN Pedido_Produto_na pp ON p.id = pp.pedido
            WHERE p.id IN :idsPedidos
            GROUP BY p.id, p.codigo, p.total, u.nome, p.status, p.endereco_entrega,u.coordenadas
            """,nativeQuery = true)
    List<EntregadorPedidoProdutoResponse> buscarPorIdsPedidos(List<Long> idsPedidos);

    @Query(value = """
            select p.*
            from pedido_na p
            where p.status = :status
            """,nativeQuery = true)
    List<Pedido> buscarPedidosProntos(String status);

    @Query(value = """
            select
            p.id as id,
            p.codigo as codigo,
            p.total as valor,
            u.nome as cliente,
            count(pp.id) as quantidadeItens,
            p.status as status,
            p.endereco_entrega as endereco,
            p.taxa_entrega as taxaEntrega,
            u.coordenadas as coordenadas
            FROM pedido_na p
            LEFT JOIN Usuario_na u ON p.cliente = u.id
            LEFT JOIN Pedido_Produto_na pp ON p.id = pp.pedido
            WHERE p.entregador = :entregador AND p.status = :status
            GROUP BY p.id, p.codigo, p.total, u.nome, p.status, p.endereco_entrega,u.coordenadas
            """,nativeQuery = true)
    List<EntregadorPedidoProdutoResponse> buscarPedidosAceitos(Long entregador, String status);

    @Query(value = """
            select
            CAST(SUM(CASE WHEN p.entregador = :entregador THEN 1 ELSE 0 END) as Integer) as totalAceitos,
            CAST(SUM(CASE WHEN pr.entregador = :entregador THEN 1 ELSE 0 END) as Integer) as totalRecusados,
            CAST(SUM(CASE WHEN p.status = 'Finalizado' AND p.entregador = :entregador THEN 1 ELSE 0 END) as Integer) as totalEntregados
            from pedido_na p
            INNER JOIN pedidos_recusado_entregador_na pr ON p.id = pr.pedido and p.entregador = pr.entregador
            WHERE p.entregador = :entregador
            """, nativeQuery = true)
    RelatoriosTotaisPedidosEntregador pedidosEntregadorTotais(Long entregador);
}