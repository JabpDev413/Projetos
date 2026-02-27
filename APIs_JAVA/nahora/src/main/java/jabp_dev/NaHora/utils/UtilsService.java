package jabpdev.nahora.utils;

import jabpdev.nahora.api.entity.Logs;
import jabpdev.nahora.api.entity.LogsError;
import jabpdev.nahora.api.entity.Usuario;
import jabpdev.nahora.api.repositorios.LogsErrorRepository;
import jabpdev.nahora.api.repositorios.LogsRepository;
import jakarta.transaction.Transactional;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Map;

@Service
public class UtilsService {

    private final LogsErrorRepository logsErrorRepository;
    private final LogsRepository logsRepository;

    @Getter
    @Value("${app.remote-url}")
    private String remoteUrl;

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


}
