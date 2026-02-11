package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;

import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseItensPedidos;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.PedidoProduto;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PedidoProdutoRepository extends JpaRepository<PedidoProduto,Long> {

    @Query("""
        SELECT
            pr.nome as nomeProduto,
            pp.quantidade as quantidade
        FROM PedidoProduto pp
        JOIN pp.produto pr
        WHERE pp.pedido.id = :pedidoId
    """)
    List<ResponseItensPedidos> buscarItensDoPedido(Long pedidoId);
}