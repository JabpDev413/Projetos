package devJapb.Ecommerce.api.repository;

import devJapb.Ecommerce.api.entity.Stores;
import devJapb.Ecommerce.api.entity.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface StoresRepository extends JpaRepository<Stores, Long> {
    Optional<Stores> findBySeller(Usuario seller);
}
