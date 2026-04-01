package devJapb.Ecommerce.api.repository;

import devJapb.Ecommerce.api.entity.PasswordReset;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface PasswordResetRepository extends JpaRepository<PasswordReset,String> {
    @Query( value = """
            select
            pr.*
            FROM Password_Reset_eco pr
            WHERE pr.expirado = false
            AND pr.verificado = false
            AND pr.data_solicitacao <= :limite
            """,nativeQuery = true)
    List<PasswordReset> buscarCodigosPendentes(LocalDateTime limite);

}
