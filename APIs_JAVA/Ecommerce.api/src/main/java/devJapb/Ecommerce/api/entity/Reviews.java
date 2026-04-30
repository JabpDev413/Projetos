package devJapb.Ecommerce.api.entity;


import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "reviews_eco")
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Builder
public class Reviews {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "store")
    private Stores store;

    @ManyToOne
    @JoinColumn(name = "orders")
    private Orders order;

    @Column(name = "stars")
    private Integer stars;

    @Column(name = "comment", length = 3000)
    private String comment;

    @Column(name = "created_at")
    private LocalDateTime createdAt;
}
