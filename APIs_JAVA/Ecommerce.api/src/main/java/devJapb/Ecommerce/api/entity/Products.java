package devJapb.Ecommerce.api.entity;


import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "product_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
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

    @Column(name = "stock")
    private Integer stock;

    @Column(name = "image_name")
    private String imageName;

    @Column(name = "status")
    private Boolean status;

    @Column(name = "venda")
    private Integer venda;

    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "category")
    private Categoria category;

    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "store")
    private Stores store;
}
