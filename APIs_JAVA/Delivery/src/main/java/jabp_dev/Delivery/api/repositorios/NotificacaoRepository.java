package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.dto.response.NotificacoesClienteResponse;
import jabp_dev.Delivery.api.entity.Notificacao;
import jabp_dev.Delivery.api.entity.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface NotificacaoRepository extends JpaRepository<Notificacao, Long> {

    @Query(value = """
            select
            p.codigo as pedidoId,
            p.status as status,
            n.notificacao,
            n.visualizado as visualizado
            FROM Notificacao_na n
            LEFT JOIN Pedido_na p ON p.cliente = n.usuario_to
            WHERE n.usuario_To = :usuarioTo
            """, nativeQuery = true)
    List<NotificacoesClienteResponse> buscarNotificacoes(Long usuarioTo);

    List<Notificacao> findByUsuarioToAndVisualizadoFalse(Usuario usuarioTo);
}
//AND n.pedido = p.id