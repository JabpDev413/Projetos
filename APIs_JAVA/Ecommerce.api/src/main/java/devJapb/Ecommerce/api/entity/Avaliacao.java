package devJapb.Ecommerce.api.entity;


import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "avaliacao_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class Avaliacao {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "avaliacao")
    private Integer avaliacao;

    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "stores")
    private Stores stores;

    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "product")
    private Products product;
}
