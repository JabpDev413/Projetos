package jabp.dev.gmail.com.innamoratoapi.core.DTO.Response;

import jabp.dev.gmail.com.innamoratoapi.core.Entity.Produto;

import java.util.List;

public record ResponseCardapioProduto(
        Long idModalidade,
        String nomeModalidade,
        List<Produto> produtos
) {
}
