package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Produto_Na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Produto {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nome")
    private String nome;

    @Column(name = "descricao")
    private String descricao;

    @Column(name = "ativo")
    private Boolean ativo;

    @Column(name = "image")
    private String image;

    @Column(name = "quantidade")
    private Double quantidade;

    @Column(name = "preco")
    private Double preco;

    @Column(name = "um")
    private String um;

    @ManyToOne
    @JoinColumn(name = "categoria")
    private Categoria categoria;

}
