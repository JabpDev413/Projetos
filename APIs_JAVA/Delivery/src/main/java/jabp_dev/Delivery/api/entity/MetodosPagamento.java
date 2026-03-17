package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "metodospagamento_na")
@Setter
@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MetodosPagamento {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "metodo",unique = true)
    private String metodo;

    @Column(name = "ativo")
    private Boolean ativo;
}
