package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;

import jabp.dev.gmail.com.innamoratoapi.core.Entity.Mesa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface MesaRepository extends JpaRepository<Mesa,Long> {
    Optional<Mesa> findByMesa(String mesa);
}
