package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.entity.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UsuarioRepository extends JpaRepository<Usuario,Long> {
    Optional<Usuario> findByEmail(String email);
    Optional<Usuario> findByNome(String nome);


    @Query(value = """
            select u.* from usuario_na u
            where u.tipo = 'ADMIN'
            """,nativeQuery = true)
    Optional<Usuario> buscarAdmin();
}
