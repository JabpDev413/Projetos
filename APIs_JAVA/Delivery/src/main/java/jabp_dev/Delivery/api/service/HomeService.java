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

    public HomeDataResponse listarProdutosAtivosEPromocoes() {

        List<Produto> produtos = produtoRepository.findByAtivoTrue();
        List<Promocoes> promocoes = promocoesRepository.findAll();

        Map<String, List<ProdutoResponse>> agrupados = new LinkedHashMap<>();

        // AGRUPAR PRODUTOS
        for (Produto p : produtos) {

            String foto = "";
            if (!p.getImage().isEmpty()) {
                foto = utilsService.getRemoteUrl() + "produtos/" + p.getImage();
            }

            ProdutoResponse produto = new ProdutoResponse(
                    p.getId(),
                    p.getNome(),
                    p.getDescricao(),
                    p.getPreco(),
                    foto
            );

            agrupados
                    .computeIfAbsent(p.getCategoria().getNome(), k -> new ArrayList<>())
                    .add(produto);
        }

        // LISTA CATEGORIAS
        List<CategoriaResponse> produtosCategorias = agrupados.entrySet()
                .stream()
                .map(entry -> new CategoriaResponse(entry.getKey(), entry.getValue()))
                .toList();

        // PROMOÇÕES
        List<PromocaoResponse> produtosPromocoes = promocoes.stream().map(promo -> {

            Produto p = promo.getProduto();

            String foto = "";
            if (!p.getImage().isEmpty()) {
                foto = utilsService.getRemoteUrl() + "produtos/" + p.getImage();
            }

            return new PromocaoResponse(
                    p.getId(),
                    p.getNome(),
                    p.getDescricao(),
                    p.getPreco(),
                    promo.getPreco(),
                    foto
            );

        }).toList();

        HomeDataResponse data = new HomeDataResponse(produtosCategorias, produtosPromocoes);

        return data;
    }

    @Transactional
    public void salvarProduto(HomeSalvarProdutoRequest request) {
        Optional<Categoria> categoriaOptional = categoriaRepository.findById(request.categoria());
        Categoria categoria = categoriaOptional.orElse(null);
        Produto produto = Produto.builder()
                .nome(request.nome())
                .descricao(request.descricao())
                .image(request.image())
                .quantidade(request.quantidade())
                .categoria(categoria)
                .preco(request.preco())
                .um(request.um())
                .ativo(request.ativo())
                .build();
        Produto response = produtoRepository.save(produto);
        if (response.getId() < 0) {
            throw new ErrorException("Não foi possível incluir esse produto.");
        }
    }

    @Transactional
    public void salvarCategorias(HomeSalvarCategoriasRequest request){
        if (request.nome().isEmpty()){
            throw new ErrorException("Informe o nome da categoria.");
        }
        Optional<Categoria> categoriaOptional = categoriaRepository.findByNome(request.nome());
        if (categoriaOptional.isPresent()){
            throw new ErrorException("Categoria já existe.");
        }
        Categoria categoria = Categoria.builder()
                .nome(request.nome())
                .build();
        Categoria response = categoriaRepository.save(categoria);
        if (response.getId() < 0 ){
            throw new ErrorException("Não foi possível incluir essa categoria.");
        }
    }

    @Transactional
    public void incluirPromocao(HomeSalvarPromocaoRequest request){
        Optional<Produto> produtoOptional = produtoRepository.findById(request.produto());
        if (!produtoOptional.get().getAtivo()){
            throw new ErrorException("Produto inativo, não é possível incluir a promoção.");
        }
        Optional<Produto> produtoAdicionalOptional = produtoRepository.findById(request.produtoAdicional());
        if (!produtoAdicionalOptional.get().getAtivo()){
            throw new ErrorException("Produto adicional inativo, não é possível incluir a promoção.");
        }
        Promocoes promocoes = Promocoes.builder()
                .produto(produtoOptional.get())
                .preco(request.preco())
                .ativa(true)
                .adicional(produtoAdicionalOptional.get())
                .build();
        Promocoes response = promocoesRepository.save(promocoes);
        if (response.getId() < 0 ){
            throw new ErrorException("Não foi possível incluir a promoção.");
        }
    }

    @Transactional
    public void incluirMetodosPagamento(MetodosPagamentoRequest request){
        Optional<MetodosPagamento> metodosPagamentoOptional = metodosPagamentoRepository.findByMetodo(request.nome());
        if (metodosPagamentoOptional.isPresent()){
            throw new ErrorException("Metodo de pagamento já cadastrado");
        }
        MetodosPagamento metodosPagamento = MetodosPagamento.builder()
                .metodo(request.nome())
                .build();
        MetodosPagamento response = metodosPagamentoRepository.save(metodosPagamento);
        if (response.getId() < 0){
            throw new ErrorException("Não foi possível incluir esse metodo de pagamento");
        }
    }
}