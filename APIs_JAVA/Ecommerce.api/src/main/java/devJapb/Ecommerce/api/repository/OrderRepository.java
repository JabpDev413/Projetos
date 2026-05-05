package devJapb.Ecommerce.api.repository;

import devJapb.Ecommerce.api.dto.responses.SellerOrderDb;
import devJapb.Ecommerce.api.dto.responses.SellerOrderResponse;
import devJapb.Ecommerce.api.entity.Orders;
import devJapb.Ecommerce.api.entity.Stores;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface OrderRepository extends JpaRepository<Orders,Long> {


    @Query(value =
            "select to_char(created_at, 'DD/MM') as day, " +
                    "        SUM(total_value) as value, " +
                    "        CAST(created_at AS DATE) as data_referencia " +
                    "    FROM orders_eco " +
                    "    WHERE store = :store " +
                    "      AND created_at >= CURRENT_DATE - CAST(:dias || ' days' AS INTERVAL) " +
                    "    GROUP BY data_referencia, day " +
                    "    ORDER BY data_referencia ASC",
            nativeQuery = true)
    List<Object[]> findSalesChartData( Long store, Integer dias);

    // Soma total de vendas
    @Query(value = "SELECT SUM(o.total_value) FROM orders_eco o WHERE o.store = :store AND o.status = 'COMPLETADO' ",nativeQuery = true)
    Double sumTotalSalesByStore(Long store);

    // Conta pedidos que não foram finalizados/cancelados
    @Query(value = "SELECT COUNT(o) FROM orders_eco o WHERE o.store = :store AND o.status NOT IN ('Cancelado', 'Entregue')",nativeQuery = true)
    Integer countActiveOrders(Long store);

    // Busca os últimos pedidos para a lista do rodapé
    List<Orders> findTop5ByStoreOrderByCreatedAtDesc(Stores store);

    @Query(value = """
            select
            o.id as id,
            o.order_number as orderNumber,
            to_char(o.created_at, 'DD/MM/YYYY') as data,
            o.total_value as valueTotal,
            o.status as status,
            pm.description as paymentMethod,
            c.name as customerName,
            o.customer_address as customerAddress,
            (
            select JSONB_AGG(item)::text
            FROM (
            select
            oi.id as itemId,
            p.name as productName,
            p.description as productDescription,
            p.price as productPrice,
            p.tamanho as tamanho,
            p.image_name as image,
            cat.description as category
            FROM ordem_item_eco oi
            JOIN product_eco p ON oi.item = p.id
            JOIN category_eco cat ON p.category = cat.id
            WHERE oi.ordem = o.id
            ) item
            ) as orderItens
            FROM orders_eco o
            JOIN payment_method_eco pm ON o.payment_method = pm.id
            JOIN usuario_eco c ON o.customer = c.id
            WHERE o.store = :store
            """,nativeQuery = true)
    List<SellerOrderDb> findOrdersSeller(Long store);

    Optional<Orders> findByIdAndStore(Long id, Stores store);
}
