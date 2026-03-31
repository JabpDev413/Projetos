package devJapb.Ecommerce.api.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "logs_error")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class LogsError {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "detalhes")
    private String detalhes;

    @Column(name = "status_code")
    private Integer statusCode;

    @Column(name = "error")
    private String error;

    @Column(name = "date_time")
    private LocalDateTime dateTime;
}
