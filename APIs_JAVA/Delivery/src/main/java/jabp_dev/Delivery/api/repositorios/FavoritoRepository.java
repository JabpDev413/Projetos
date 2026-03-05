package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.entity.Favorito;
import jabp_dev.Delivery.api.entity.Pedido;
import jabp_dev.Delivery.api.entity.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface FavoritoRepository extends JpaRepository<Favorito,Long> {
    Optional<Favorito> findByPedidoAndCliente(Pedido pedido, Usuario usuario);
}
