package jabp_dev.Delivery.api.repositorios;


import jabp_dev.Delivery.api.entity.Logs;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LogsRepository extends JpaRepository<Logs,Long> {
}
