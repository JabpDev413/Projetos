package devJapb.Ecommerce.api.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "password_reset_eco")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
@Builder
public class PasswordReset {

    @Id
    @Column(name = "email")
    private String email;

    @Column(name = "code")
    private Integer code;

    @Column(name = "data_solicitacao")
    private LocalDateTime dataSolicitacao;

    @Column(name = "verificado")
    private Boolean verificado;

    @Column(name = "expirado")
    private Boolean expirado;

    @Column(name = "data_expiracao")
    private LocalDateTime dataExpiracao;
}
