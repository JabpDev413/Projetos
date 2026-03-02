package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.entity.PedidoProduto;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PedidoProdutoRepository extends JpaRepository<PedidoProduto,Long> {
}
