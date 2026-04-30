package devJapb.Ecommerce.api.entity;


import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "stores_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class Stores {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "seller")
    private Usuario seller;

    @Column(name = "nome_loja")
    private String nomeLoja;

    @Column(name = "cnpj_cpf")
    private String documentId;

    @Column(name = "balance")
    private Double balance;

    @Column(name = "ative")
    private Boolean ative;

    @Column(name = "alert_email")
    private Boolean alertEmail;

    @Column(name = "alert_push_notification")
    private Boolean alertPushNotification;



}
