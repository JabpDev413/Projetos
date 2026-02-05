package jabpDev.ServicosPro.api.Repositorys;

import jabpDev.ServicosPro.api.Entitys.UserFromToken;
import jabpDev.ServicosPro.api.Entitys.UsuarioPrestador;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;


@Repository
public interface RespositoryUserFromToken extends JpaRepository<UserFromToken,Long> {
    Optional<UserFromToken> findByUsuarioIdAndToken(
            Long usuarioId,
            String token
    );

    List<UserFromToken> findByUsuarioId(Long usuarioId);

}
