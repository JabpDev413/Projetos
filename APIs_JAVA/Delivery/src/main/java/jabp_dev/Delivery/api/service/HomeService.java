package jabp_dev.Delivery.api.service;


import jabp_dev.Delivery.api.dto.request.HomeSalvarProdutoRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarPromocaoRequest;
import jabp_dev.Delivery.api.dto.request.MetodosPagamentoRequest;
import jabp_dev.Delivery.api.dto.response.CategoriaResponse;
import jabp_dev.Delivery.api.dto.response.HomeDataResponse;
import jabp_dev.Delivery.api.dto.request.HomeSalvarCategoriasRequest;
import jabp_dev.Delivery.api.dto.response.ProdutoResponse;
import jabp_dev.Delivery.api.dto.response.PromocaoResponse;
import jabp_dev.Delivery.api.entity.Categoria;
import jabp_dev.Delivery.api.entity.MetodosPagamento;
import jabp_dev.Delivery.api.entity.Produto;
import jabp_dev.Delivery.api.entity.Promocoes;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.CategoriaRepository;
import jabp_dev.Delivery.api.repositorios.MetodosPagamentoRepository;
import jabp_dev.Delivery.api.repositorios.ProdutoRepository;
import jabp_dev.Delivery.api.repositorios.PromocoesRepository;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
@AllArgsConstructor
public class HomeService {
    private ProdutoRepository produtoRepository;
    private PromocoesRepository promocoesRepository;
    private UtilsService utilsService;
    private CategoriaRepository categoriaRepository;
    private MetodosPagamentoRepository metodosPagamentoRepository;

//    public HomeDataResponse listarProdutosAtivosEPromocoes() {
//
//        List<Produto> produtos = produtoRepository.findByAtivoTrueAndExcluidoFalse();
//        List<Promocoes> promocoes = promocoesRepository.findByAtivaTrue();
//        String url = utilsService.getRemoteUrl();
//
//        Map<String, List<ProdutoResponse>> agrupados = new LinkedHashMap<>();
//
//        // AGRUPAR PRODUTOS
//        for (Produto p : produtos) {
//
//            String foto = "";
//            if (!p.getImage().isEmpty()) {
//                foto = url + p.getImage();
//            }
//
//            ProdutoResponse produto = new ProdutoResponse(
//                    p.getId(),
//                    p.getNome(),
//                    p.getDescricao(),
//                    p.getPreco(),
//                    foto.isEmpty() ? "" : foto
//            );
//
//            agrupados
//                    .computeIfAbsent(p.getCategoria().getNome(), k -> new ArrayList<>())
//                    .add(produto);
//        }
//
//        // LISTA CATEGORIAS
//        List<CategoriaResponse> produtosCategorias = agrupados.entrySet()
//                .stream()
//                .map(entry -> new CategoriaResponse(entry.getKey(),entry.getKey(), entry.getValue()))
//                .toList();
//
//        // PROMOÇÕES
//        List<PromocaoResponse> produtosPromocoes = promocoes.stream().map(promo -> {
//
//            Produto p = promo.getProduto();
//
//            String foto = "";
//            if (!p.getImage().isEmpty()) {
//                foto = url + p.getImage();
//            }else{
//                foto = "";
//            }
//
//            return new PromocaoResponse(
//                    p.getId(),
//                    p.getNome(),
//                    p.getDescricao(),
//                    p.getPreco(),
//                    promo.getPreco(),
//                    foto.isEmpty() ? "" : foto
//            );
//
//        }).toList();
//
//        HomeDataResponse data = new HomeDataResponse(produtosCategorias, produtosPromocoes);
//
//        return data;
//    }
public HomeDataResponse listarProdutosAtivosEPromocoes() {

    List<Produto> produtos = produtoRepository.findByAtivoTrueAndExcluidoFalse();
    List<Promocoes> promocoes = promocoesRepository.findByAtivaTrue();
    String url = utilsService.getRemoteUrl();

    // ALTERAÇÃO: A chave do Map agora é o objeto Categoria, não apenas o nome (String)
    Map<Categoria, List<ProdutoResponse>> agrupados = new LinkedHashMap<>();

    // AGRUPAR PRODUTOS
    for (Produto p : produtos) {
        String foto = "";
        if (p.getImage() != null && !p.getImage().isEmpty()) {
            foto = url + p.getImage();
        }

        ProdutoResponse produto = new ProdutoResponse(
                p.getId(),
                p.getNome(),
                p.getDescricao(),
                p.getPreco(),
                foto
        );

        // Agrupa usando o objeto Categoria como chave
        agrupados
                .computeIfAbsent(p.getCategoria(), k -> new ArrayList<>())
                .add(produto);
    }

    // LISTA CATEGORIAS - Agora temos acesso ao entry.getKey().getIconeString()
    List<CategoriaResponse> produtosCategorias = agrupados.entrySet()
            .stream()
            .map(entry -> new CategoriaResponse(
                    entry.getKey().getNome(),         // Nome da Categoria
                    entry.getKey().getIcone(),  // ÍCONE ADICIONADO AQUI
                    entry.getValue()                  // Lista de ProdutoResponse
            ))
            .toList();

    // PROMOÇÕES (Mantido igual, apenas com limpeza de código)
    List<PromocaoResponse> produtosPromocoes = promocoes.stream().map(promo -> {
        Produto p = promo.getProduto();
        String foto = (p.getImage() != null && !p.getImage().isEmpty()) ? url + p.getImage() : "";

        return new PromocaoResponse(
                p.getId(),
                p.getNome(),
                p.getDescricao(),
                p.getPreco(),
                promo.getPreco(),
                foto
        );
    }).toList();

    return new HomeDataResponse(produtosCategorias, produtosPromocoes);
}


}