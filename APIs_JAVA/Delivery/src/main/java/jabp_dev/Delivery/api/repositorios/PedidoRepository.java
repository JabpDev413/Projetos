package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.entity.Pedido;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PedidoRepository extends JpaRepository<Pedido,Long> {

    boolean existsByCodigo(Long codigo);
}
