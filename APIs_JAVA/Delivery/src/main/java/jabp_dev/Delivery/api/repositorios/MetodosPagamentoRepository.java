package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.entity.MetodosPagamento;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface MetodosPagamentoRepository extends JpaRepository<MetodosPagamento, Long> {
    Optional<MetodosPagamento> findByMetodo(String metodo);
}
