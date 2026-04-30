package devJapb.Ecommerce.api.repository;

import devJapb.Ecommerce.api.entity.Reviews;
import devJapb.Ecommerce.api.entity.Stores;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

@Repository
public interface ReviewsRepository extends JpaRepository<Reviews,Long> {

    // Calcula a média de estrelas da loja
    @Query(value = "SELECT AVG(r.stars) FROM reviews_eco r WHERE r.store = :store",nativeQuery = true)
    Double getAverageRatingByStore(Long store);
}
