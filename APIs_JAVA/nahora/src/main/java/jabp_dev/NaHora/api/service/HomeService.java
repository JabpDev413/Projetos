package jabpdev.nahora.api.service;


import jabpdev.nahora.api.dto.response.HomeResponse;
import jabpdev.nahora.api.entity.Produto;
import jabpdev.nahora.api.entity.Promocoes;
import jabpdev.nahora.api.repositorios.ProdutoRepository;
import jabpdev.nahora.api.repositorios.PromocoesRepository;
import jabpdev.nahora.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class HomeService {
    private ProdutoRepository produtoRepository;
    private PromocoesRepository promocoesRepository;
    private UtilsService utilsService;

    public List<HomeResponse> listarProdutosAtivosEPromocoes(){
        List<Produto> produtos = produtoRepository.findByAtivoTrue();
        List<Promocoes> promocoes = promocoesRepository.findAll();

        Map<String, List<Map<String, Object>>> agrupados = new LinkedHashMap<>();

        // AGRUPAR PRODUTOS POR CATEGORIA
        for (Produto p : produtos) {

            String categoriaNome = p.getCategoria().getNome();

            Map<String, Object> produtoMap = new LinkedHashMap<>();
            String foto = "";
            if (!p.getImage().isEmpty()){
                foto = utilsService.getRemoteUrl() + "produtos/" + p.getImage();
            }
            produtoMap.put("id", p.getId());
            produtoMap.put("nome", p.getNome());
            produtoMap.put("preco", p.getPreco());
            produtoMap.put("foto", foto);

            agrupados
                    .computeIfAbsent(categoriaNome, k -> new ArrayList<>())
                    .add(produtoMap);
        }

        // TRANSFORMAR EM LISTA FINAL DE CATEGORIAS
        List<Map<String, Object>> produtosCategorias = new ArrayList<>();

        for (var entry : agrupados.entrySet()) {
            Map<String, Object> categoriaMap = new LinkedHashMap<>();
            categoriaMap.put("categoria", entry.getKey());
            categoriaMap.put("produtos", entry.getValue());

            produtosCategorias.add(categoriaMap);
        }

        // PRODUTOS EM PROMOÇÃO
        List<Map<String, Object>> produtosPromocoes = new ArrayList<>();

        for (Promocoes promo : promocoes) {

            Produto p = promo.getProduto();

            Map<String, Object> promoMap = new LinkedHashMap<>();
            String foto = "";
            if (!p.getImage().isEmpty()){
                foto = utilsService.getRemoteUrl() + "produtos/" + p.getImage();
            }
            promoMap.put("id", p.getId());
            promoMap.put("nome", p.getNome());
            promoMap.put("precoOriginal", p.getPreco());
            promoMap.put("precoPromocional", promo.getPreco());
            promoMap.put("foto", foto);

            produtosPromocoes.add(promoMap);
        }

        // JSON FINAL
        Map<String, Object> response = new LinkedHashMap<>();
        response.put("produtosCategorias", produtosCategorias);
        response.put("produtosPromocoes", produtosPromocoes);

        return List.of(new HomeResponse(response));

    }
}
