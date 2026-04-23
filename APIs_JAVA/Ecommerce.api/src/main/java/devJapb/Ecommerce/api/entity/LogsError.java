package devJapb.Ecommerce.api.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "logs_error_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class LogsError {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "status_code")
    private Integer statusCode;

    @Column(name = "error",columnDefinition = "TEXT")
    private String error;

    @Column(name = "date_time")
    private LocalDateTime dateTime;

    @Column(name = "local")
    private String local;
}
