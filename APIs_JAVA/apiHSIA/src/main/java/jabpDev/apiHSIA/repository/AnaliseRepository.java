package jabpDev.apiHSIA.repository;

import jabpDev.apiHSIA.entity.Analise;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface AnaliseRepository extends JpaRepository<Analise,Long> {
}
