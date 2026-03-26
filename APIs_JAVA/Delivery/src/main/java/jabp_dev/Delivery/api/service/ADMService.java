package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.request.HomeSalvarCategoriasRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarProdutoRequest;
import jabp_dev.Delivery.api.dto.request.HomeSalvarPromocaoRequest;
import jabp_dev.Delivery.api.dto.request.MetodosPagamentoRequest;
import jabp_dev.Delivery.api.dto.response.UsuarioResponse;
import jabp_dev.Delivery.api.dto.response.adm.ProdutosResponse;
import jabp_dev.Delivery.api.dto.response.adm.*;
import jabp_dev.Delivery.api.entity.*;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.*;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestBody;

import java.io.*;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.Base64;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class ADMService {

    private PedidoRepository pedidoRepository;
    private PedidoProdutoRepository pedidoProdutoRepository;
    private ProdutoRepository produtoRepository;
    private CategoriaRepository categoriaRepository;
    private UtilsService utilsService;
    private PromocoesRepository promocoesRepository;
    private MetodosPagamentoRepository metodosPagamentoRepository;
    private UsuarioRepository usuarioRepository;
    private DespachoService despachoService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Transactional
    public void salvarProduto(HomeSalvarProdutoRequest request){
        String foto = "";
        Optional<Categoria> categoriaOptional = categoriaRepository.findById(request.categoria());
        Categoria categoria = categoriaOptional.orElse(null);

        Produto produto = Produto.builder()
                .nome(request.nome().isEmpty() ? "" : request.nome())
                .descricao(request.descricao().isEmpty() ?  "" : request.descricao())
//                .image(request.foto() == null || request.foto().isEmpty() ? "" : foto)
                .quantidade(request.tamanho() == 0 ? 0 : request.tamanho())
                .categoria(categoria.getId() == 0 ? null : categoria )
                .preco(request.preco() == 0 ? null : request.preco())
                .um(request.um().isEmpty() ? "" : request.um())
                .ativo(request.ativo())
                .excluido(false)
                .build();
        Produto response = produtoRepository.save(produto);
        if (response.getId() < 0) {
            throw new ErrorException("Não foi possível incluir esse produto.");
        }else{
            if (request.foto() != null && !request.foto().isEmpty()){
                String uploadDir = new File(utilsService.getSaveUrl()).getAbsolutePath();
                File diretorio = new File(uploadDir);
                if (!diretorio.exists()){
                    boolean criarDir = diretorio.mkdirs();
                    if (!criarDir){
                        foto = "";
                    }
                }
                foto = response.getId() + ".png";
                File destino = new File(diretorio,foto);
                String fotoBase64 = request.foto();
                if (fotoBase64.contains(",")){
                    fotoBase64 = fotoBase64.split(",")[1];
                }
                try{
                    byte[] fotoFinal = Base64.getDecoder().decode(fotoBase64);
                    OutputStream stream = new FileOutputStream(destino);
                    stream.write(fotoFinal);
                    stream.flush();
                    System.out.println("Foto salva com sucesso: " + foto);
                    response.setImage(foto);
                    produtoRepository.save(response);
                }catch (Exception e){
                    System.out.println("Exception ao salvar foto: " + e.getMessage());
                }
            }
            if (request.promocao()){
                Promocoes promocoes = Promocoes.builder()
                        .ativa(true)
                        .produto(response)
                        .preco(request.precoPromocional())
                        .build();
                Promocoes promocoesResponse = promocoesRepository.save(promocoes);
                if (promocoesResponse.getId() < 0){
                    throw new ErrorException("Não foi possível incluir a promoção");
                }
            }
        }
    }

    @Transactional
    public void incluirPromocao(HomeSalvarPromocaoRequest request){
        Optional<Produto> produtoOptional = produtoRepository.findById(request.produto());
        if (!produtoOptional.get().getAtivo()){
            throw new ErrorException("Produto inativo, não é possível incluir a promoção.");
        }
        Optional<Promocoes> promocoesOptional = promocoesRepository.findByProduto(produtoOptional.get());
        if (promocoesOptional.isPresent()){
            Promocoes promocoes = promocoesOptional.get();
            promocoes.setAtiva(request.ativa());
            promocoes.setPreco(request.preco() == null ? 0 : request.preco());
            Promocoes response = promocoesRepository.save(promocoes);
            if (!response.getAtiva().equals(request.ativa()) ){
                throw new ErrorException("Não foi possível incluir a promoção.");
            }
        }else{
            Promocoes promocoes = Promocoes.builder()
                    .produto(produtoOptional.get())
                    .preco(request.preco() == null ? 0 : request.preco())
                    .ativa(request.ativa())
                    .build();
            Promocoes response = promocoesRepository.save(promocoes);
            if (!response.getAtiva().equals(request.ativa()) ){
                throw new ErrorException("Não foi possível incluir a promoção.");
            }
        }
    }

    public List<AdmPedidoPorStatusResponse> buscarPedidosAdmin(){
        List<String> statusAlvo = List.of("Pendente", "Preparo", "Caminho","Pronto");
        List<Pedido> pedidosDoBanco = pedidoRepository.findByStatus(statusAlvo);

        // Agrupa (o filtro já foi feito no SQL)
        return pedidosDoBanco.stream()
                .collect(Collectors.groupingBy(Pedido::getStatus))
                .entrySet().stream()
                .map(entry -> new AdmPedidoPorStatusResponse(
                        entry.getKey(),
                        convertListPedidos(entry.getValue())
                ))
                .collect(Collectors.toList());
    }

    private List<AdmPedidoResponse> convertListPedidos(List<Pedido> pedido){
        return pedido.stream().map(p -> new AdmPedidoResponse(
                p.getId(),
                p.getCodigo(),
                p.getDataCriacao(),
                p.getDataCofirmacao(),
                p.getDateSaida(),
                p.getEnderecoEntrega(),
                p.getEntregador() != null ? p.getEntregador().getNome() : "Não atribuído",
                p.getCliente().getNome(),
                p.getTotal(),
                p.getTaxaEntrega(),
                convertProdutos(pedidoProdutoRepository.findByPedido(p))
        )).collect(Collectors.toList());
    }

    private List<AdmPedidoProdutoResponse> convertProdutos(List<PedidoProduto> itens) {
        return itens.stream().map(item -> new AdmPedidoProdutoResponse(
                item.getProduto().getId(),
                item.getProduto().getNome(),
                item.getQuantidade(),
                item.getPreco()
        )).collect(Collectors.toList());
    }


    @Transactional
    public void aceitarPedido(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDataCofirmacao(LocalDateTime.now());
        pedido.setStatus("Preparo");
        pedido.setTempoEstimado("00:45");
        pedidoRepository.save(pedido);
    }

    @Transactional
    public void pedidoPronto(Long pedidoId) throws IOException {
        try{
            Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
            Pedido pedido = pedidoOptional.get();
            pedido.setStatus("Pronto");
            Pedido response = pedidoRepository.save(pedido);
        }catch (Exception e){
            System.out.println("Erro ao notificar ao entregador: " + Arrays.toString(e.getStackTrace()));
            throw new ErrorException("Não foi possível notificar aos entregadores");
        }
    }

    @Transactional
    public void pedidoEntrega(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDateSaida(LocalDateTime.now());
        pedido.setStatus("Caminho");
        pedidoRepository.save(pedido);
    }

    @Transactional
    public void pedidoFinalizar(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDateSaida(LocalDateTime.now());
        pedido.setStatus("Finalizado");
        pedidoRepository.save(pedido);
    }

    @Transactional
    public void pedidoCancelar(Long pedidoId){
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
        Pedido pedido = pedidoOptional.get();
        pedido.setDateSaida(LocalDateTime.now());
        pedido.setStatus("Cancelado");
        pedidoRepository.save(pedido);
    }

    public ProdutosCategoriasResponse listarProdutosCategorias(){
        List<ProdutosResponse> produtos = produtoRepository.buscarProdutos();
        List<CategoriasResponse> categorias = categoriaRepository.buscarCategorias();

        return new ProdutosCategoriasResponse(
                produtos,
                categorias
        );
    }

    @Transactional
    public void editarProduto(AdmEditarProdutoRequest request){
        String foto = "";

        if (request.foto() != null && !request.foto().isEmpty()){
            String uploadDir = new File(utilsService.getRemoteUrl()).getAbsolutePath();
            File diretorio = new File(uploadDir);
            if (!diretorio.exists()){
                boolean criarDir = diretorio.mkdirs();
                if (!criarDir){
                    foto = "";
                }
            }
            foto = request.nome().trim().replaceAll("[^a-zA-Z0-9]", "_") + ".png";
            File destino = new File(diretorio,foto);
            String fotoBase64 = request.foto();
            if (fotoBase64.contains(",")){
                fotoBase64 = fotoBase64.split(",")[1];
            }
            try{
                byte[] fotoFinal = Base64.getDecoder().decode(fotoBase64);
                OutputStream stream = new FileOutputStream(destino);
                stream.write(fotoFinal);
                stream.flush();
                System.out.println("Foto salva com sucesso: " + foto);
            }catch (Exception e){
                System.out.println("Exception ao salvar foto: " + e.getMessage());
            }
        }

        Optional<Produto> produtoOptional = produtoRepository.findById(request.id());
        if (produtoOptional.isPresent()){
            Produto produto = produtoOptional.get();
            produto.setNome(request.nome().isEmpty() ? produto.getNome() : request.nome());
            produto.setDescricao(request.descricao().isEmpty() ? produto.getDescricao() : request.descricao());
            produto.setImage(foto.isEmpty() ? produto.getImage() : foto);
            produto.setQuantidade(request.tamanho() == 0 ? produto.getQuantidade() : request.tamanho());
            produto.setCategoria(request.categoria() == 0 ? produto.getCategoria() : categoriaRepository.findById(request.categoria()).orElse(null));
            produto.setPreco(request.preco() == 0 ? produto.getPreco() : request.preco());
            produto.setUm(request.um().isEmpty() ? produto.getUm() : request.um());
            produto.setAtivo(request.ativo());
            Produto response = produtoRepository.save(produto);
            if (response.getId() < 0) {
                throw new ErrorException("Não foi possível editar o produto.");
            }
        }
    }

    @Transactional
    public void inativarProduto(Long produtoId){
        Optional<Produto> produtoOptional = produtoRepository.findById(produtoId);
        if (produtoOptional.isPresent()){
            Produto produto = produtoOptional.get();
            if (produto.getAtivo() == true){
                produto.setAtivo(false);
            }else{
                produto.setAtivo(true);
            }
            produtoRepository.save(produto);
        }
    }

    @Transactional
    public void deletarProduto(Long produtoId){
        Optional<Produto> produtoOptional = produtoRepository.findById(produtoId);
        produtoOptional.ifPresent(produto -> produtoRepository.delete(produto));
    }
//!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! CATEGORIAS !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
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
                .icone(request.icone().isEmpty() ? "" : request.icone())
                .build();
        Categoria response = categoriaRepository.save(categoria);
        if (response.getId() < 0 ){
            throw new ErrorException("Não foi possível incluir essa categoria.");
        }
    }

    @Transactional
    public void editarCategorias(HomeSalvarCategoriasRequest request){
        if (request.nome().isEmpty()){
            throw new ErrorException("Informe o nome da categoria.");
        }
        Optional<Categoria> categoriaOptional = categoriaRepository.findById(request.id());
        Categoria categoria = categoriaOptional.get();
        categoria.setNome(request.nome());
        categoria.setIcone(request.icone().isEmpty() ? "" : request.icone());
        Categoria response = categoriaRepository.save(categoria);
        if (!response.getNome().equals(request.nome())){
            throw new ErrorException("Não foi possível editar essa categoria");
        }
    }

    public List<CategoriasResponse> listarCategorias(){
        return categoriaRepository.buscarCategorias();
    }

    //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! METODOS PAGAMENTO !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    public List<AdmMetodosPagamentoResponse> listarMetodosPagamento(){
        return metodosPagamentoRepository.buscarMetodos();
    }

    @Transactional
    public void incluirMetodosPagamento(MetodosPagamentoRequest request){
        Optional<MetodosPagamento> metodosPagamentoOptional = metodosPagamentoRepository.findByMetodo(request.nome());
        if (metodosPagamentoOptional.isPresent()){
            throw new ErrorException("Metodo de pagamento já cadastrado");
        }
        MetodosPagamento metodosPagamento = MetodosPagamento.builder()
                .metodo(request.nome())
                .ativo(true)
                .build();
        MetodosPagamento response = metodosPagamentoRepository.save(metodosPagamento);
        if (response.getId() < 0){
            throw new ErrorException("Não foi possível incluir esse método de pagamento");
        }
    }

    @Transactional
    public void editarMetodosPagamento(MetodosPagamentoRequest request){
        Optional<MetodosPagamento> metodosPagamentoOptional = metodosPagamentoRepository.findById(request.id());
        MetodosPagamento metodosPagamento = metodosPagamentoOptional.get();
        metodosPagamento.setMetodo(request.nome());
        MetodosPagamento response = metodosPagamentoRepository.save(metodosPagamento);
        if (!response.getMetodo().equals(request.nome())){
            throw new ErrorException("Não foi possível editar esse método de pagamento");
        }
    }

    @Transactional
    public void inativarMetodosPagamento(MetodosPagamentoRequest request){
        Optional<MetodosPagamento> metodosPagamentoOptional = metodosPagamentoRepository.findById(request.id());
        MetodosPagamento metodosPagamento = metodosPagamentoOptional.get();
        metodosPagamento.setAtivo(request.ativo());
        MetodosPagamento response = metodosPagamentoRepository.save(metodosPagamento);
        if (!response.getAtivo().equals(request.ativo())){
            throw new ErrorException("Não foi possível inativar esse método de pagamento");
        }
    }

    @Transactional
    public UsuarioResponse editarInformacoesADM(AdmUsuarioRequest request){
        Usuario usuario = utilsService.getUsuario();
        String senha = passwordEncoder.encode(request.senha());
        usuario.setNome(request.nome());
        usuario.setPassword(senha);
        Usuario response = usuarioRepository.save(usuario);
        return new UsuarioResponse(
                response.getId(),
                response.getNome(),
                "",
                response.getEmail(),
                "",
                response.getTipo(),
                response.getCoordenadas()
        );
    }

}
