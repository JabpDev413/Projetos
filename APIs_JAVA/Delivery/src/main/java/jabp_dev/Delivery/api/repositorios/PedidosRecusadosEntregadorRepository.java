package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.entity.PedidosRecusadosEntregador;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PedidosRecusadosEntregadorRepository extends JpaRepository<PedidosRecusadosEntregador,Long> {}
