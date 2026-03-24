package jabp_dev.Delivery.api.entity;


import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "pedidos_recusado_entregador_na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PedidosRecusadosEntregador {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "pedido")
    private Pedido pedido;

    @ManyToOne
    @JoinColumn(name = "entregador")
    private Usuario entregador;

    @ManyToOne
    @JoinColumn(name = "cliente")
    private Usuario cliente;

    @ManyToOne
    @JoinColumn(name = "admin")
    private Usuario admin;

    @Column(name = "motivo")
    private String motivo;

    @Column(name = "dataTime")
    private LocalDateTime dataCancelamento;
}
