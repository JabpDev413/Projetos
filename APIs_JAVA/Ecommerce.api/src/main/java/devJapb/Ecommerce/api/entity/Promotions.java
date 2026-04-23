package devJapb.Ecommerce.api.entity;


import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "promotion_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class Promotions {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "produto")
    private Products produto;

    @Column(name = "price")
    private Double price;

    @Column(name = "ativa")
    private Boolean ativa;
}
