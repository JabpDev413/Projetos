package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.dto.response.adm.ProdutosResponse;
import jabp_dev.Delivery.api.entity.Produto;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProdutoRepository extends JpaRepository<Produto, Long> {
    List<Produto> findByAtivoTrueAndExcluidoFalse();

    @Query(value = """
            select
            p.id as id,
            p.nome as nome,
            p.descricao as descricao,
            c.nome as categoria,
            p.preco as preco,
            pp.preco as precoPromocao,
            p.um as um,
            p.quantidade as quantidade,
            p.ativo as ativo,
            pp.ativa as promocao
            FROM Produto_na p
            LEFT JOIN Promocoes_Na pp ON p.id = pp.produto
            LEFT JOIN Categoria_na c ON p.categoria = c.id
            WHERE p.excluido = false
            """,nativeQuery = true)
    List<ProdutosResponse> buscarProdutos();
}