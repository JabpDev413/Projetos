package jabp_dev.Delivery.api.repositorios;

import jabp_dev.Delivery.api.entity.LogsError;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LogsErrorRepository extends JpaRepository<LogsError,Long> {

}
