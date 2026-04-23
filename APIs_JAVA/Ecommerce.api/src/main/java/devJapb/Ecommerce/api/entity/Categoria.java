package devJapb.Ecommerce.api.entity;

import devJapb.Ecommerce.api.enuns.CategoriaEnum;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "category_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class Categoria {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    @Column(unique = true, nullable = false)
    private CategoriaEnum nome;

    @Column(name = "description")
    private String description;
}
