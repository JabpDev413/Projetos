package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;

import jabp.dev.gmail.com.innamoratoapi.core.Entity.Mesa;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Pedido;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PedidoRepository extends JpaRepository<Pedido,Long> {
    Optional<Pedido> findByMesa(Long idMesa);
    Optional<Pedido> findByIdAndMesa(Long pedidoId, Mesa mesa);

    @Query(value = """
        SELECT p.*
        FROM Pedido p
        WHERE p.mesa = :mesaId
          AND p.status = 'Pendente'
        ORDER BY p.data DESC, p.time DESC
    """,nativeQuery = true)
    List<Pedido> buscarPedidosPendentesPorMesa(Long mesaId);

    @Query(value = """
            select
            p.*
            FROM Pedido p
            WHERE p.status = 'Pendente'
            ORDER BY P.data DESC, p.time DESC
            """,nativeQuery = true)
    List<Pedido> findByStatus();
}