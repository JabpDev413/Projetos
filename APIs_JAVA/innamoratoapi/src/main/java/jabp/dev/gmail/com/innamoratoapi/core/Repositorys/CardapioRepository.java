package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;

import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseCardapio;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Cardapio;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;


@Repository
public interface CardapioRepository  extends JpaRepository<Cardapio,Long> {

    @Query(value = """
    select
        c.id,
        c.nome,
        count(distinct m.id) as totalModalidade,
        count(p.id) as totalProdutos
    
    FROM Cardapio c
    LEFT JOIN Modalidade m ON c.id = m.cardapio
    LEFT JOIN Produto p ON p.modalidade = m.id
    GROUP BY c.id, c.nome
""", nativeQuery = true)
    List<ResponseCardapio> findByIdGroupByIdAndNome();

}
