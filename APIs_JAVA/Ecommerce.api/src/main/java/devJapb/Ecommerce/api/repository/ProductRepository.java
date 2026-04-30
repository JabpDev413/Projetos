package devJapb.Ecommerce.api.repository;

import com.fasterxml.jackson.annotation.JsonIgnore;
import devJapb.Ecommerce.api.dto.responses.SellerProductResponse;
import devJapb.Ecommerce.api.entity.Categoria;
import devJapb.Ecommerce.api.entity.Products;
import devJapb.Ecommerce.api.entity.Stores;
import jakarta.persistence.Column;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ProductRepository extends JpaRepository<Products,Long> {
    Optional<Products> findByNameAndStore(String name, Stores store);


    @Query(value = """
            select
            p.id AS id,
            p.name AS name,
            p.description AS description,
            p.price AS price,
            p.tamanho AS tamanho,
            p.stock AS stock,
            p.image_name AS imageName,
            p.category AS category,
            p.store AS store,
            COALESCE(pp.ativa, false) AS promocao,
            pp.price AS precoPromocional,
            CAST(COALESCE(AVG(a.avaliacao), 0) AS INTEGER) AS avaliacao,
            p.venda AS vendas,
            p.status as status
            FROM product_eco p
            LEFT JOIN promotion_eco pp ON p.id = pp.produto
            LEFT JOIN avaliacao_eco a ON p.id = a.product
            LEFT JOIN stores_eco S ON p.store = s.id
            LEFT JOIN category_eco c ON p.category = c.id
            WHERE p.store = :store AND p.excluido = false
            GROUP BY p.id, pp.id
            """,nativeQuery = true)
    List<SellerProductResponse> findAllProducts(Long store);


    @Query(value = "SELECT COUNT(p) FROM product_eco p WHERE p.store = :store AND p.stock <= 5",nativeQuery = true)
    Integer countLowStockByStore(Long store);
}