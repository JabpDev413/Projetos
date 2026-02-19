package jabpDev.ServicosPro.api.Dto.Request;

import org.springframework.web.multipart.MultipartFile;

import java.util.List;

public record RequestFinalizarServico(
        Long idPedido,
        String obervacao,
        Integer avaliacao,
        List<String> files
) {
}
