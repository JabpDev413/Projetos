package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.SQLDelete;
import org.hibernate.annotations.SQLRestriction;

@Entity
@Table(name = "Produto_Na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@SQLDelete(sql = """
UPDATE Produto_Na
SET excluido = true
WHERE id = ?
""")
@SQLRestriction("excluido = false")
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

    @Column(name = "excluido",columnDefinition = "boolean default false",nullable = false)
    private Boolean excluido;

    @ManyToOne
    @JoinColumn(name = "categoria")
    private Categoria categoria;

}
