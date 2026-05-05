package devJapb.Ecommerce.api.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;


@Entity
@Table(name = "orders_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class Orders {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "store")
    private Stores store;

    @Column(name = "order_number",unique = true)
    private String orderNumber;

    @ManyToOne
    @JoinColumn(name = "customer")
    private Usuario customer;

    @Column(name = "total_value")
    private Double totalValue;

    @Column(name = "status")
    private String status;

    @ManyToOne
    @JoinColumn(name = "payment_method")
    private PaymentMethod paymentMethod;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "customer_address", length = 3000)
    private String customerAddress;

    @Column(name = "created_at_send")
    private LocalDateTime createdAtSend;
}
