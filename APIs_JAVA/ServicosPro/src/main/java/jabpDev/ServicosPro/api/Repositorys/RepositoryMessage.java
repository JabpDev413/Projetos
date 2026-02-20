package jabpDev.ServicosPro.api.Repositorys;

import jabpDev.ServicosPro.api.Dto.Response.ResponseConversasDto;
import jabpDev.ServicosPro.api.Dto.Response.ResponseMessageDto;
import jabpDev.ServicosPro.api.Entitys.Message;
import jabpDev.ServicosPro.api.Entitys.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface RepositoryMessage extends JpaRepository<Message,Long> {
    @Query(value = """
            select
            m.id as id,
            m.usuario_from as usuarioFrom,
            m.usuario_to as usuarioTo,
            m.message as message,
            m.data_time as dataTime,
            m.foto as foto 
            FROM Message m
            WHERE 
            (m.usuario_from = :usuarioFrom AND m.usuario_to =:usuarioTo)
            OR
            (m.usuario_to = :usuarioTo AND m.usuario_from = :usuarioFrom)
            ORDER BY m.data_time ASC  
            """,nativeQuery = true)
    List<ResponseMessageDto> findByUsuarioFromAndUsuarioToOrderByDataTime(Long usuarioFrom, Long usuarioTo);

    @Query(value = """
SELECT
    m.id as idMessage,
    uf.id AS idFrom,
    uf.nome AS nomeFrom,
    COUNT(m.id) AS qtdeVisualizados
FROM message m
JOIN usuario uf ON uf.id = m.usuario_from
WHERE m.usuario_to = :usuarioId
AND m.visualizado = false
GROUP BY uf.id, uf.nome, m.id
ORDER BY MAX(m.data_time) DESC
""", nativeQuery = true)
    List<ResponseConversasDto> findVisualizadoFalse(Long usuarioId);

    @Query(value = """
            SELECT
                (
                    SELECT
                    m2.id
                    FROM messagesp m2
                    WHERE m2.usuario_from = uf.id
                      AND m2.usuario_to = :usuarioId
                    ORDER BY m2.data_time DESC
                    LIMIT 1
                ) AS idMessage,
                uf.id AS idFrom,
                uf.nome AS nomeFrom,
                COUNT(m.id) AS qtdeVisualizados
            FROM messagesp m
            JOIN usuariosp uf ON uf.id = m.usuario_from
            WHERE m.usuario_to = :usuarioId
            GROUP BY uf.id, uf.nome
            ORDER BY MAX(m.data_time) DESC
""", nativeQuery = true)
    List<ResponseConversasDto> findVisualizadoTrue(Long usuarioId);

}
