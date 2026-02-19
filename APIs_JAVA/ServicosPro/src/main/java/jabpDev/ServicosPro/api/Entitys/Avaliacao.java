package jabpDev.ServicosPro.api.Entitys;


import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "AvaliacaoSP")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Avaliacao {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "usuario")
    private Usuario usuario;

    @Column(name = "avaliacao",nullable = false)
    private Integer nota;
}
