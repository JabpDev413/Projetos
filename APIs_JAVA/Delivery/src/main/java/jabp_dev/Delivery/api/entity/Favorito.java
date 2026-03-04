package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Favorito_na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Favorito {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "favorito")
    private Boolean favorito;

    @ManyToOne
    @JoinColumn(name = "cliente")
    private Usuario cliente;

    @ManyToOne
    @JoinColumn(name = "pedido")
    private Pedido pedido;
}
