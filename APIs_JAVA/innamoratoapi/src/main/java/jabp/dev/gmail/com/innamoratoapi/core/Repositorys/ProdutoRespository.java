package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;

import jabp.dev.gmail.com.innamoratoapi.core.Entity.Produto;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;


@Repository
public interface ProdutoRespository  extends JpaRepository<Produto,Long> {
    @Query(value = """
    select p.*
    from produto p
    JOIN modalidade m on m.id = p.modalidade
    WHERE p.ativo = true
    ORDER BY m.id
""", nativeQuery = true)
    List<Produto> findByAtivoTrue();



}
