package jabp_dev.Delivery.api.exception;

import jabp_dev.Delivery.api.entity.LogsError;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.servlet.http.HttpServletRequest;
import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

@ControllerAdvice
@AllArgsConstructor
public class GlobalException {
    private UtilsService logsService;

    @ExceptionHandler(ErrorException.class)
    public ResponseEntity<?> handleErrorException(ErrorException ex, HttpServletRequest request){
        Map<String, Object> bodyException = new LinkedHashMap<>();
        Map<String, Object> bodyPrint = new LinkedHashMap<>();
        StackTraceElement[] stack = ex.getStackTrace();
        String fileName = stack.length > 0 ? stack[0].getFileName() : null;
        Integer lineNumber = stack.length > 0 ? stack[0].getLineNumber() : null;
        String methodName = stack.length > 2 ? stack[2].getMethodName() : null;
        LogsError logsError = LogsError.builder()
                .timestamp(LocalDateTime.now())
                .status(HttpStatus.NOT_FOUND.value())
                .error(ex.getMessage())
                .fileName(fileName)
                .lineNumber(lineNumber)
                .methodName(methodName)
                .build();
        logsService.gravarLogsError(logsError);

        bodyPrint.put("timestamp", LocalDateTime.now());
        bodyPrint.put("status", HttpStatus.INTERNAL_SERVER_ERROR.value());
        bodyPrint.put("error","Recurso não encontrado");
        bodyPrint.put("message",Arrays.toString(ex.getStackTrace()));
        bodyPrint.put("fileName", fileName);
        bodyPrint.put("lineNumber", lineNumber);
        bodyPrint.put("methodName", methodName);
        System.out.println(bodyPrint);

        bodyException.put("message", ex.getMessage());
        return new ResponseEntity<>(bodyException,HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<?> handleException(Exception ex, HttpServletRequest request){
        Map<String, Object> bodyException = new LinkedHashMap<>();
        Map<String, Object> bodyPrint = new LinkedHashMap<>();

        StackTraceElement[] stack = ex.getStackTrace();
        String fileName = stack.length > 0 ? stack[0].getFileName() : null;
        Integer lineNumber = stack.length > 0 ? stack[0].getLineNumber() : null;
        String methodName = stack.length > 2 ? stack[2].getMethodName() : null;
        LogsError logsError = LogsError.builder()
                .timestamp(LocalDateTime.now())
                .status(HttpStatus.INTERNAL_SERVER_ERROR.value())
                .error(ex.getMessage())
                .fileName(fileName)
                .lineNumber(lineNumber)
                .methodName(methodName)
                .build();
        logsService.gravarLogsError(logsError);

        bodyPrint.put("timestamp", LocalDateTime.now());
        bodyPrint.put("status", HttpStatus.INTERNAL_SERVER_ERROR.value());
        bodyPrint.put("error","Error interno do servidor");
        bodyPrint.put("message",Arrays.toString(ex.getStackTrace()));
        bodyPrint.put("fileName", fileName);
        bodyPrint.put("lineNumber", lineNumber);
        bodyPrint.put("methodName", methodName);
        System.out.println(bodyPrint);

        bodyException.put("message", "Erro interno do servidor");
        return new ResponseEntity<>(bodyException,HttpStatus.INTERNAL_SERVER_ERROR);
    }
}
