package devJapb.Ecommerce.api.repository;

import devJapb.Ecommerce.api.entity.Products;
import devJapb.Ecommerce.api.entity.Promotions;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface PromotionRepository extends JpaRepository<Promotions,Long> {
    Optional<Promotions> findByProduto(Products produto);
}
