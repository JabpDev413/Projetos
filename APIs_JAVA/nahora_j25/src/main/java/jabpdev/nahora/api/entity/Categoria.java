package jabpdev.nahora.api.entity;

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

    @Column(name = "nome")
    private String nome;

}
