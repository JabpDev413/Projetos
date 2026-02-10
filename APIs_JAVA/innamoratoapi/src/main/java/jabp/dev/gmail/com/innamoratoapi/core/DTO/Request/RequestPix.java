package jabp.dev.gmail.com.innamoratoapi.core.DTO.Request;

import java.math.BigDecimal;
import java.util.List;

public record RequestPix(
        String descricao,
        BigDecimal valor,
        String email,
        String nome,
        String cnpj,
        List<RequestProdutoQuantidade> produtosQuantidade
) {
}
