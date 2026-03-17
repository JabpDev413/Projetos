package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.dto.response.adm.AdmMetodosPagamentoResponse;
import jabp_dev.Delivery.api.entity.MetodosPagamento;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface MetodosPagamentoRepository extends JpaRepository<MetodosPagamento, Long> {
    Optional<MetodosPagamento> findByMetodo(String metodo);

    @Query(value = """
            select
            mp.id as id,
            mp.metodo as metodo,
            mp.ativo as ativo
            FROM
            metodospagamento_na mp
            """, nativeQuery = true)
    List<AdmMetodosPagamentoResponse> buscarMetodos();
}
