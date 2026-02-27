package jabpdev.nahora.api.repositorios;


import jabpdev.nahora.api.entity.Promocoes;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PromocoesRepository extends JpaRepository<Promocoes,Long> {

}
