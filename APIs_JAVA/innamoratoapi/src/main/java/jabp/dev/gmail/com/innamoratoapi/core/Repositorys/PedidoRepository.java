package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;

import jabp.dev.gmail.com.innamoratoapi.core.Entity.Pedido;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PedidoRepository extends JpaRepository<Pedido,Long> {
    Optional<Pedido> findByMesa(Long idMesa);

    @Query("""
        SELECT p
        FROM Pedido p
        WHERE p.mesa.id = :mesaId
          AND p.status = 'Pendente'
        ORDER BY p.data DESC, p.time DESC
    """)
    List<Pedido> buscarPedidosPendentesPorMesa(Long mesaId);
}
