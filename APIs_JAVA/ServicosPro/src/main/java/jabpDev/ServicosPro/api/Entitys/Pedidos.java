package jabpDev.ServicosPro.api.Entitys;


import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalTime;

@Entity
@Table(name = "PedidosSP")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Pedidos {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "categoria")
    private Categorias categoria;

    @ManyToOne
    @JoinColumn(name = "cliente")
    private Usuario cliente;

    @ManyToOne
    @JoinColumn(name = "prestador")
    private UsuarioPrestador prestador;

    @Column(name = "titulo")
    private String titulo;

    @Column(name = "descricao")
    private String descricao;

    @Column(name = "dataPublicacao")
    private LocalDate dataPublicacao;

    @Column(name = "horaPublicacao")
    private LocalTime horaPublicacao;

    @Column(name = "dataModificacao")
    private LocalDate dataModificacao;

    @Column(name = "dataFinalizado")
    private LocalDate dataFinalizado;

    @Column(name = "status")
    private String status;

    @Column(name = "endereco")
    private String endereco;

    @Column(name = "prioridade")
    private Boolean prioridade;

}
