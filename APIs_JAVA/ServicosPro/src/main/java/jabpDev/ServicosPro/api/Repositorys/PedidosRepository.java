package jabpDev.ServicosPro.api.Repositorys;

import jabpDev.ServicosPro.api.Dto.Response.ResponseClientePedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponseClienteTimeLine;
import jabpDev.ServicosPro.api.Dto.Response.ResponsePedidosPrestador;
import jabpDev.ServicosPro.api.Dto.Response.ResponsePrestadorPedido;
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
    @Query(value = """
            select
            COUNT(p)
            FROM PedidosSP p
            WHERE p.cliente = :cliente AND p.status = :status
            """,nativeQuery = true)
    Long findByClienteAndStatus(Long cliente, String status );

    @Query(value = """
           select
           p.id as idPedido,
           p.status as status,
           c.nome as categoria,
           p.titulo as titulo,
           p.data_publicacao as data,
           u.nome as prestador
           FROM PedidosSP p
           LEFT JOIN CategoriasSP c ON p.categoria = c.id
           LEFT JOIN UsuarioSP u ON p.prestador = u.id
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
           LEFT JOIN CategoriasSP c ON p.categoria = c.id
           LEFT JOIN UsuarioSP u ON p.prestador = u.id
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
           LEFT JOIN CategoriasSP c ON p.categoria = c.id
           LEFT JOIN UsuarioSP u ON p.prestador = u.id
           WHERE p.status = 'Finalizado' OR p.status = 'Cancelado' AND p.cliente = :cliente
           """,nativeQuery = true)
    List<ResponseClientePedido> findByStatusFinalizado(String status, Long cliente);

    @Query(value = """
            select
            COUNT(p)
            FROM PedidosSP p
            WHERE p.prestador = :usuarioId
            """,nativeQuery = true)
    Long findByPrestador(Long usuarioId);

    @Query(value = """
            select
            p.id as idPedido,
            p.prioridade as prioridade,
            p.categoria as idCategoria,
            c.nome as categoria,
            p.titulo as titulo,
            p.descricao as descricao,
            p.data_publicacao as dataPublicacao,
            p.endereco as endereco,
            u.nome as nomeCliente,
            u.telefone as telefone,
            u.foto as fotoCliente,
            u.id as idCliente,
            u.avaliacao as avaliacao
            FROM PedidosSP p
            LEFT JOIN CategoriasSP c ON p.categoria = c.id
            LEFT JOIN UsuarioSP u ON p.cliente = u.id
            WHERE p.status = 'Pendente'
            """,nativeQuery = true)
    List<ResponsePedidosPrestador> findByStatus();

    @Query(value = """
            select
            p.titulo as title,
            c.nome as categoria,
            u.nome as prestador,
            p.status as status,
            p.data_publicacao as dataPublicacao,
            p.data_modificacao as dataModificacao,
            p.data_finalizado as dataFinalizado,
            u.id as idPrestador
            FROM PedidosSP p
            LEFT JOIN usuario_prestadorsp up ON p.prestador = up.id
            LEFT JOIN UsuarioSP u ON up.usuario = u.id
            LEFT JOIN CategoriasSP c ON p.categoria = c.id
            WHERE p.id = :idPedido
            """,nativeQuery = true)
    ResponseClienteTimeLine findByDates(Long idPedido);

    //********************************************************************************************************
    @Query(value = """
           select
           p.id as idPedido,
           p.status as status,
           c.nome as categoria,
           p.titulo as titulo,
           p.data_modificacao as data,
           u.nome as cliente,
           u.id as idCliente
           FROM PedidosSP p
           LEFT JOIN CategoriasSP c ON p.categoria = c.id
           LEFT JOIN UsuarioSP u ON p.cliente = u.id
           WHERE p.status = :status AND p.prestador = :cliente
           """,nativeQuery = true)
    List<ResponsePrestadorPedido> findByAndamento(String status, Long cliente);
    @Query(value = """
           select
           p.id as idPedido,
           p.status as status,
           c.nome as categoria,
           p.titulo as titulo,
           p.data_finalizado as data,
           u.nome as cliente,
           u.id as idCliente
           FROM PedidosSP p
           LEFT JOIN CategoriasSP c ON p.categoria = c.id
           LEFT JOIN UsuarioSP u ON p.cliente = u.id
           WHERE p.status = :status AND p.prestador = :cliente
           """,nativeQuery = true)
    List<ResponsePrestadorPedido> findByCancelado(String status, Long cliente);

}