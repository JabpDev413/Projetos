package jabp_dev.Delivery.api.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "LogsError_Na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LogsError {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "timestamp")
    private LocalDateTime timestamp;

    @Column(name = "status")
    private Integer status;

    @Column(name = "error",length = 1500)
    private String error;

    @Column(name = "fileName")
    private String fileName;

    @Column(name = "lineNumber")
    private Integer lineNumber;

    @Column(name = "methodName")
    private String methodName;

    @ManyToOne
    @JoinColumn(name = "usuarioLogado")
    private Usuario usuarioLogado;
}
