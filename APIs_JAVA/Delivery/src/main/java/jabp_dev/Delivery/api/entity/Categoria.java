package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Categoria_Na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Categoria {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nome",unique = true)
    private String nome;

    @Column(name = "icone")
    private String icone;

    @Column(name = "cor")
    private String cor;

}
