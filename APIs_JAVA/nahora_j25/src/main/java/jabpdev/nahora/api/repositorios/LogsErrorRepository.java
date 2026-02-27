package jabpdev.nahora.api.repositorios;

import jabpdev.nahora.api.entity.LogsError;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LogsErrorRepository extends JpaRepository<LogsError,Long> {

}
