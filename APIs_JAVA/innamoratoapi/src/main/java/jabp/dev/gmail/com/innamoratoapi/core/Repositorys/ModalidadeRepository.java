package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;


import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseCardapio;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseModalidades;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Modalidade;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ModalidadeRepository  extends JpaRepository<Modalidade,Long> {
    List<Modalidade>findByCardapio(Long idCardapio);

    @Query(value = """
    select
        m.id,
        m.nome,
        count(p.id) as totalProdutos
    
    FROM Modalidade m
    LEFT JOIN Produto p ON p.modalidade = m.id
    GROUP BY m.id, m.nome
""", nativeQuery = true)
    List<ResponseModalidades> findByIdGroupByIdAndNome();
}
