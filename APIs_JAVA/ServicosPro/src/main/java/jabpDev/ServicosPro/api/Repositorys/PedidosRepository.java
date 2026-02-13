package jabpDev.ServicosPro.api.Repositorys;

import jabpDev.ServicosPro.api.Dto.Response.ResponseClientePedido;
import jabpDev.ServicosPro.api.Entitys.Pedidos;
import jabpDev.ServicosPro.api.Entitys.Usuario;
import jakarta.validation.Valid;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;


@Repository
public interface PedidosRepository extends JpaRepository<Pedidos,Long> {
    Long findByClienteAndStatus(Usuario cliente, String status );

    @Query(value = """
           select
           p.id as idPedido,
           p.status as status,
           c.nome as categoria,
           p.titulo as titulo,
           p.data_publicacao as data,
           u.nome as prestador
           FROM PedidosSP p
           LEFT JOIN Categorias c ON p.categoria = c.id
           LEFT JOIN Usuario u ON p.prestador = u.id
           WHERE p.status = 'Pendente' AND p.cliente = :cliente
            """,nativeQuery = true)
    List<ResponseClientePedido> findByStatusPendente(String status, Long cliente);


    @Query(value = """
           select
           p.id as idPedido,
           p.status as status,
           c.nome as categoria,
           p.titulo as titulo,
           p.data_publicacao as data,
           u.nome as prestador
           FROM PedidosSP p
           LEFT JOIN Categorias c ON p.categoria = c.id
           LEFT JOIN Usuario u ON p.prestador = u.id
           WHERE p.status = 'Andamento' AND p.cliente = :cliente
            """,nativeQuery = true)
    List<ResponseClientePedido> findByStatusAndamento(String status, Long cliente);

    @Query(value = """
           select
           p.id as idPedido,
           p.status as status,
           c.nome as categoria,
           p.titulo as titulo,
           p.data_publicacao as data,
           u.nome as prestador
           FROM PedidosSP p
           LEFT JOIN Categorias c ON p.categoria = c.id
           LEFT JOIN Usuario u ON p.prestador = u.id
           WHERE p.status = 'Finalizado' OR p.status = 'Cancelado' AND p.cliente = :cliente
            """,nativeQuery = true)
    List<ResponseClientePedido> findByStatusFinalizado(String status, Long cliente);
}
