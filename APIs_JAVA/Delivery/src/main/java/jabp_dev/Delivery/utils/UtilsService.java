package jabp_dev.Delivery.utils;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.security.Keys;
import jabp_dev.Delivery.api.entity.Logs;
import jabp_dev.Delivery.api.entity.LogsError;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.repositorios.LogsErrorRepository;
import jabp_dev.Delivery.api.repositorios.LogsRepository;
import jakarta.transaction.Transactional;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@Service
public class UtilsService {

    private final LogsErrorRepository logsErrorRepository;
    private final LogsRepository logsRepository;

    @Getter
    @Value("${app.remote-url}")
    private String remoteUrl;

    @Getter
    @Value("${jwt.secret}")
    private String secretKey;

    public UtilsService(LogsErrorRepository logsErrorRepository,LogsRepository logsRepository){
        this.logsErrorRepository = logsErrorRepository;
        this.logsRepository = logsRepository;
    }

    @Transactional
    public void gravarLogsError(LogsError request){
        LogsError logsError = LogsError.builder()
                .timestamp(request.getTimestamp())
                .status(request.getStatus())
                .error(request.getError())
                .fileName(request.getFileName())
                .lineNumber(request.getLineNumber())
                .methodName(request.getMethodName())
                .build();
        logsErrorRepository.save(logsError);
    }

    @Transactional
    public void gravarLogs(Map<String,Object> map){
        Logs logs = Logs.builder()
                .timestamp(LocalDateTime.now())
                .methodName((String) map.get("methodName"))
                .fileName((String) map.get("fileName"))
                .parametros((String) map.get("parametros"))
                .usuario((Usuario) map.get("usuario"))
                .build();
        logsRepository.save(logs);
    }

    public String gerarToken(String email){
        Map<String,Object> claims = new HashMap<>();
        claims.put("email",email);
        return Jwts.builder().setClaims(claims)
                .setIssuedAt(new Date(System.currentTimeMillis()))
                .setExpiration(Date.from(LocalDateTime.now().plusDays(30).atZone(ZoneId.systemDefault()).toInstant()))
                .signWith(Keys.hmacShaKeyFor(secretKey.getBytes()), SignatureAlgorithm.HS256)
                .compact();
    }


}
