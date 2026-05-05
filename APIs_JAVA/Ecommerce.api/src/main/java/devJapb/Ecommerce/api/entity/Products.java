package devJapb.Ecommerce.api.entity;


import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.SQLDelete;
import org.hibernate.annotations.SQLRestriction;

@Entity
@Table(name = "product_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
@SQLDelete(sql = """
UPDATE product_eco
SET excluido = true
WHERE id = ?
""")
@SQLRestriction("excluido = false")
public class Products {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "name", unique = true)
    private String name;

    @Column(name = "description")
    private String description;

    @Column(name = "price")
    private Double price;

    @Column(name = "tamanho")
    private String tamanho;

    @Column(name = "cor")
    private String cor;

    @Column(name = "stock")
    private Integer stock;

    @Column(name = "image_name")
    private String imageName;

    @Column(name = "status")
    private Boolean status;

    @Column(name = "venda")
    private Integer venda;

    @Column(name = "excluido",columnDefinition = "boolean default false",nullable = false)
    private Boolean excluido;

    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "category")
    private Categoria category;

    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "store")
    private Stores store;
}
