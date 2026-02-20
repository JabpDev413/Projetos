package jabpDev.ServicosPro.api.Entitys;


import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "CategoriasSP")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Categorias {

    @Id
    @Column(name = "id")
    private Long id;

    @Column(name = "nome")
    private String nome;
}
