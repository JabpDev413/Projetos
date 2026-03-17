package jabp_dev.Delivery.api.repositorios;


import jabp_dev.Delivery.api.entity.Produto;
import jabp_dev.Delivery.api.entity.Promocoes;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PromocoesRepository extends JpaRepository<Promocoes,Long> {
    Optional<Promocoes> findByProduto(Produto produto);

    List<Promocoes> findByAtivaTrue();
}
