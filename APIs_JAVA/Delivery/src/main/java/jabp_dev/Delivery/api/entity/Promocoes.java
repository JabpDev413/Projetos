package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Promocoes_Na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Promocoes {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "produto")
    private Produto produto;

    @Column(name = "preco")
    private Double preco;

    @Column(name = "ativa")
    private Boolean ativa;

    @ManyToOne
    @JoinColumn(name = "adicional")
    private Produto adicional;

}
