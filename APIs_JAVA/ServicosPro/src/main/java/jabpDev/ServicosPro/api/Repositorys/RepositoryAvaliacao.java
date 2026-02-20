package jabpDev.ServicosPro.api.Repositorys;

import jabpDev.ServicosPro.api.Entitys.Avaliacao;
import jabpDev.ServicosPro.api.Entitys.UsuarioPrestador;
import jakarta.validation.Valid;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;


@Repository
public interface RepositoryAvaliacao extends JpaRepository<Avaliacao,Long> {


    @Query(value = """
            select
            AVG(a.avaliacao)
            FROM AvaliacaoSP a
            WHERE a.usuario = :idUsuario
            """,nativeQuery = true)
    Double calcularAvaliacao(Long idUsuario);
}
