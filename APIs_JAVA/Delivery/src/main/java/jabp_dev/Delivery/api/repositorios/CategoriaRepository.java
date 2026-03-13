package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.dto.response.adm.CategoriasResponse;
import jabp_dev.Delivery.api.entity.Categoria;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CategoriaRepository extends JpaRepository<Categoria,Long> {
    Optional<Categoria> findByNome(String nome);

    @Query(value = """
            select
            c.id as id,
            c.nome as nome
            from Categoria_Na c
            """,nativeQuery = true)
    List<CategoriasResponse> buscarCategorias();
}
