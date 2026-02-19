package jabpDev.ServicosPro.api.Entitys;


import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "FotosSP")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FotoServico {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "usuario")
    private Usuario usuario;

    @Column(name = "foto")
    private String foto;
}
