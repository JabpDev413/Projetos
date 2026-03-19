package jabp_dev.Delivery.api.entity;

import jabp_dev.Delivery.api.enuns.TipoUsuario;
import jakarta.persistence.*;
import lombok.*;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.List;

@Entity
@Table(name = "Usuario_Na")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Usuario implements UserDetails {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "nome")
    private String nome;

    @Column(name = "email",unique = true,nullable = false)
    private String email;

    @Column(name = "password")
    private String password;

    @Column(name="endereco")
    private String endereco;

    @Column(name="coordenadas")
    private String coordenadas;

    @Column(name = "telefone")
    private String telefone;

    @Column(name = "whatsapp")
    private Boolean whatsapp;

    @Enumerated(EnumType.STRING)
    private TipoUsuario tipo;



    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        return List.of();
    }

    @Override
    public String getPassword() {
        return "";
    }

    @Override
    public String getUsername() {
        return email;
    }
}
