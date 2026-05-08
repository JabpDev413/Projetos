package devJapb.Ecommerce.api.repository;

import com.fasterxml.jackson.annotation.JsonIgnore;
import devJapb.Ecommerce.api.dto.responses.CustomerDashboardResponse;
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

    @Query(value = """
            select
            p.id as id,
            p.name as name,
            CAST(COALESCE(AVG(a.avaliacao), 0) AS INTEGER) AS avaliacao,
            COUNT(a.id) AS totalAvaliacoes,
            p.tamanho as tamanho,
            p.cor as cor,
            p.description as description,
            p.image_name as image,
            c.id as category,
            s.id as store,
            s.nome_loja as storeName,
            p.price as preco,
            pp.price as precoPromocao,
            pp.ativa as promocao
            FROM Product_eco p
            JOIN Stores_eco s ON p.store = s.id
            JOIN Category_eco c ON p.category = c.id
            LEFT JOIN avaliacao_eco a ON a.product = p.id
            LEFT JOIN promotion_eco pp ON pp.produto = p.id
            WHERE s.ative = true
            AND p.stock > 1
            GROUP BY
            p.id, p.name, p.tamanho,p.cor,
            p.description, p.image_name, c.id, s.id, pp.price, pp.ativa
            """,nativeQuery = true)
    List<CustomerDashboardResponse> findByStoreAtiveTrue();

}