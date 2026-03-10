package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "notificacao_na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Notificacao {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "usuarioTo")
    private Usuario usuarioTo;

    @ManyToOne
    @JoinColumn(name = "usuarioFrom")
    private Usuario usuarioFrom;

    @Column(name = "notificacao")
    private String notificacao;

    @Column(name = "dataTime")
    private LocalDateTime dataTime;

    @Column(name = "visualizado")
    private Boolean visualizado;

    @ManyToOne
    @JoinColumn(name = "pedido")
    private Pedido pedido;
}
