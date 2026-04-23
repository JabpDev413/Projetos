package devJapb.Ecommerce.api.repository;

import devJapb.Ecommerce.api.dto.responses.AppCategorysResponse;
import devJapb.Ecommerce.api.entity.Categoria;
import devJapb.Ecommerce.api.enuns.CategoriaEnum;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CategoriaRepository extends JpaRepository<Categoria, Long> {
    Optional<Categoria> findByNome(CategoriaEnum nome);
}
