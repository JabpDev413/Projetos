package devJapb.Ecommerce.api.entity;


import devJapb.Ecommerce.api.enuns.CategoriaEnum;
import devJapb.Ecommerce.api.enuns.PaymentEnum;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "payment_method_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class PaymentMethod {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    @Column(unique = true, nullable = false)
    private PaymentEnum nome;

    @Column(name = "description")
    private String description;

    @Column(name = "ative")
    private Boolean ative;
}
