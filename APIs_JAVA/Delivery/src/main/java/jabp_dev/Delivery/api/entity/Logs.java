package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;
import org.w3c.dom.Text;

import java.time.LocalDateTime;

@Entity
@Table(name = "Logs_Na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Logs {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "timestamp")
    private LocalDateTime timestamp;

    @Column(name = "methodName")
    private String methodName;

    @Column(name = "fileName")
    private String fileName;

    @Column(name = "parametros",length = 1500)
    private String parametros;

    @ManyToOne
    @JoinColumn(name = "usuario")
    private Usuario usuario;
}
