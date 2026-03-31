package devJapb.Ecommerce.api.repository;

import devJapb.Ecommerce.api.entity.LogsError;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LogsErrorRepository extends JpaRepository<LogsError,Long> {
}
