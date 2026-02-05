package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;


import jabp.dev.gmail.com.innamoratoapi.core.Entity.Modalidade;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ModalidadeRepository  extends JpaRepository<Modalidade,Long> {
    List<Modalidade>findByCardapio(Long idCardapio);
}
