package jabpDev.ServicosPro.api.Repositorys;

import jabpDev.ServicosPro.api.Entitys.Avaliacao;
import jabpDev.ServicosPro.api.Entitys.FotoServico;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;


@Repository
public interface RepositoryFotos extends JpaRepository<FotoServico,Long> {
}
