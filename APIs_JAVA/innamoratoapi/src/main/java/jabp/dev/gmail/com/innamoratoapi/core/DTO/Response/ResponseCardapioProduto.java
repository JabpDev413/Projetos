package jabp.dev.gmail.com.innamoratoapi.core.DTO.Response;

import java.util.List;

public record ResponseCardapioProduto(
        Long idModalidade,
        String nomeModalidade,
        List<jabp.dev.gmail.com.innamoratoapi.core.Entity.Produto> produtos
) {
}
