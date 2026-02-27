package jabp_dev.Delivery.api.repositorios;


import jabp_dev.Delivery.api.entity.Promocoes;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PromocoesRepository extends JpaRepository<Promocoes,Long> {

}
