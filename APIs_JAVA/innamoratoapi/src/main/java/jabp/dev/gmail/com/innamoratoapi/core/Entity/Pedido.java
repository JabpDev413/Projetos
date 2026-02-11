package jabp.dev.gmail.com.innamoratoapi.core.Entity;


import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

@Entity
@Table
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Pedido {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Long id;

    @Column(name = "nrPedido")
    private Long nrPedido;

    @Column(name = "data")
    private LocalDate data;

    @Column(name = "time")
    private LocalTime time;

    @Column(name = "status")
    private String status;

    @Column(name = "vlTotal")
    private Float vlTotal;

    @Column(name = "statusPayment")
    private String statusPayment;

    @OneToMany(mappedBy = "pedido", cascade = CascadeType.ALL)
    private List<PedidoProduto> produtos;

    @ManyToOne
    @JoinColumn(name = "mesa")
    private Mesa mesa;
}
