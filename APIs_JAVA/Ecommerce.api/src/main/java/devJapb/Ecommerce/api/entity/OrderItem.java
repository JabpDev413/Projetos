package devJapb.Ecommerce.api.entity;


import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "ordem_item_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class OrderItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "ordem")
    private Orders ordem;

    @ManyToOne
    @JoinColumn(name = "item")
    private Products item;
}
