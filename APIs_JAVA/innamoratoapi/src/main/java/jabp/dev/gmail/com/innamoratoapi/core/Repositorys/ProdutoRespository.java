package jabp.dev.gmail.com.innamoratoapi.core.Repositorys;

import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponseProdutoCliente;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Produto;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;


@Repository
public interface ProdutoRespository  extends JpaRepository<Produto,Long> {
    @Query(value = """
    select p.id as id,
    p.nome as nome,
    p.preco as preco,
    p.descricao as descricao
    from produto p
    WHERE p.ativo = true AND p.modalidade = :idModalidade
""", nativeQuery = true)
    List<ResponseProdutoCliente> findByAtivoTrue(long idModalidade);




}
