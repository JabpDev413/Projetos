package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.time.LocalTime;

@Entity
@Table(name = "Pedido_na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Pedido {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "codigo")
    private Long codigo;

    @ManyToOne
    @JoinColumn(name = "cliente")
    private Usuario cliente;

    @Column(name = "status")
    private String status;

    @Column(name = "statuspagamento")
    private String statusPagamento;

    @Column(name = "dataCriacao")
    private LocalDateTime dataCriacao;

    @Column(name = "dataCofirmacao")
    private LocalDateTime dataCofirmacao;

    @Column(name = "dataSaida")
    private LocalDateTime dateSaida;

    @Column(name = "dataFinalizacao")
    private LocalDateTime dateFinalizacao;

    @Column(name = "dataCancelamento")
    private LocalDateTime dateCancelamento;

    @Column(name = "subTotal")
    private Double subTotal;

    @Column(name = "taxaEntrega")
    private Double taxaEntrega;

    @Column(name = "desconto")
    private Double desconto;

    @Column(name = "total")
    private Double total;

    @Column(name = "troco")
    private Double troco;

    @Column(name = "entregar")
    private Boolean entregar;

    @Column(name = "enderecoEntrega")
    private String enderecoEntrega;

    @ManyToOne
    @JoinColumn(name = "metodoPagamento")
    private MetodosPagamento metodoPagamento;

    @Column(name = "tempoEstimado")
    private LocalTime tempoEstimado;

    @ManyToOne
    @JoinColumn(name = "entregador")
    private Usuario entregador;

    @Column(name = "avaliacao")
    private Integer avaliacao;

    @Column(name = "observacoes")
    private String observacoes;


}
