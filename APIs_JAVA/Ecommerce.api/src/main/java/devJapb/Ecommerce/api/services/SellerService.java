package devJapb.Ecommerce.api.services;

import com.fasterxml.jackson.annotation.JsonIgnore;
import devJapb.Ecommerce.api.dto.request.SellerAddProductRequest;
import devJapb.Ecommerce.api.dto.responses.*;
import devJapb.Ecommerce.api.entity.*;
import devJapb.Ecommerce.api.enuns.CategoriaEnum;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.repository.*;
import devJapb.Ecommerce.api.utils.JwtService;
import devJapb.Ecommerce.api.utils.Utils;
import jakarta.mail.Store;
import jakarta.persistence.Column;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.ObjectMapper;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class SellerService {

    private ProductRepository productRepository;
    private PromotionRepository promotionRepository;
    private Utils utils;
    private StoresRepository storesRepository;
    private CategoriaRepository categoriaRepository;
    private PaymentMethodRepository paymentMethodRepository;
    private OrderRepository orderRepository;
    private ReviewsRepository reviewsRepository;
    private ObjectMapper objectMapper;
    private JwtService jwtService;


    @Transactional
    public List<SellerProductResponse> addProduct(SellerAddProductRequest body) throws Exception{
        try {
            Usuario usuario = utils.getUsuario();
            Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
            if (storesOptional.isPresent()){
                Optional<Products> productsOptional = productRepository.findByNameAndStore(utils.formatarNome(body.nome()), storesOptional.get());
                if (productsOptional.isPresent()){
                    throw new CustomException("Produto já existente");
                }
                CategoriaEnum categoriaEnum = CategoriaEnum.fromDescricao(body.categoria().toUpperCase().trim());
                Optional<Categoria> categoriaOptional = Optional.ofNullable(categoriaRepository.findByNome(categoriaEnum).orElseThrow(() -> new CustomException("Categotia não encontrada")));
                Products products = Products.builder()
                        .name(body.nome())
                        .description(body.descricao().isEmpty() ? "" : body.descricao())
                        .price(body.preco() == 0.0 ? 0.0 : body.preco())
                        .tamanho(body.tamanho().isEmpty() ? "" : body.tamanho())
                        .stock(body.estoque() == 0 ? 0 : body.estoque())
                        .category(categoriaOptional.get())
                        .store(storesOptional.get())
                        .status(body.status())
                        .build();
                Products response = productRepository.save(products);
                if (response.getId() > 0){
                    String foto = utils.salvarFotoBase64(body.image(),"C:/Users/jorge.prado/Downloads/pessoais/Projetos/E-commerce-fotos/products", response.getId(), storesOptional.get().getId());
                    if (!foto.isEmpty()){
                        response.setImageName(foto);
                        productRepository.save(response);
                    }
                    if (body.promocao()){
                        Optional<Promotions> promotionsOptional = promotionRepository.findByProduto(response);
                        double price = body.precoPromocao() != 0.0 ? body.precoPromocao() : 0.0;
                        if (promotionsOptional.isPresent()){
                            if(promotionsOptional.get().getAtiva()){
                                throw new CustomException("Produto com promoção ativa");
                            }else{
                                Promotions promotions = promotionsOptional.get();
                                promotions.setAtiva(true);
                                promotions.setPrice(price);
                                promotions.setProduto(response);
                                promotionRepository.save(promotions);
                            }
                        }else{
                            Promotions promotions = new Promotions();
                            promotions.setAtiva(true);
                            promotions.setPrice(price);
                            promotions.setProduto(response);
                            promotionRepository.save(promotions);
                        }
                    }
                    return productRepository.findAllProducts(storesOptional.get().getId());
                }else{
                    throw new CustomException("Não foi possível incluir o produto na loja.");
                }
            }else{
                throw new CustomException("Loja não encontrada");
            }
        } catch (Exception e) {
            System.err.println("Error service: " + e.getMessage());
            throw new CustomException("Não foi possível adicionar o produto");
        }
    }

    public List<SellerProductResponse> findAllProduct()throws Exception{
        try {
            Usuario usuario = utils.getUsuario();
            Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
            if (storesOptional.isPresent()){
                Stores stores = storesOptional.get();
                return productRepository.findAllProducts(stores.getId());
            }else {
                return new ArrayList<>();
            }
        }catch (Exception e){
            System.err.println("Error service: " + e.getMessage());
            throw new CustomException("Problemas ao buscar seus produtos.\nTentar de novo mais tarde");
        }
    }

    @Transactional
    public List<SellerProductResponse> editProduct(SellerAddProductRequest body) throws Exception {
        try {
            Usuario usuario = utils.getUsuario();
            Stores store = storesRepository.findBySeller(usuario)
                    .orElseThrow(() -> new CustomException("Loja não encontrada"));

            Products product = productRepository.findById(body.id())
                    .orElseThrow(() -> new CustomException("Produto não encontrado."));

            // 1. Atualização dos campos básicos
            CategoriaEnum categoriaEnum = CategoriaEnum.fromDescricao(body.categoria().toUpperCase().trim());
            Categoria categoria = categoriaRepository.findByNome(categoriaEnum)
                    .orElseThrow(() -> new CustomException("Categoria não encontrada"));

            product.setName(body.nome());
            product.setDescription(body.descricao() == null ? "" : body.descricao());
            product.setPrice(body.preco());
            product.setTamanho(body.tamanho() == null ? "" : body.tamanho());
            product.setStock(body.estoque());
            product.setCategory(categoria);
            product.setStatus(body.status());

            // 2. Lógica da Imagem: Só altera se vier uma string Base64 (não vazia)
            if (body.image() != null && !body.image().isEmpty()) {
                String caminho = "C:/Users/jorge.prado/Downloads/pessoais/Projetos/E-commerce-fotos/products";
                String foto = utils.salvarFotoBase64(body.image(), caminho, product.getId(), store.getId());
                if (!foto.isEmpty()) {
                    product.setImageName(foto);
                }
            }

            // Salva o produto primeiro para garantir que os dados básicos e imagem persistam
            productRepository.save(product);

            // 3. Lógica da Promoção (Corrigida para desativar também)
            Optional<Promotions> promotionsOptional = promotionRepository.findByProduto(product);

            if (body.promocao()) {
                // Lógica para ATIVAR ou ATUALIZAR promoção
                Promotions promotion = promotionsOptional.orElse(new Promotions());
                promotion.setProduto(product);
                promotion.setPrice(body.precoPromocao());
                promotion.setAtiva(true);
                promotionRepository.save(promotion);
            } else {
                // Lógica para DESATIVAR promoção caso ela exista
                if (promotionsOptional.isPresent()) {
                    Promotions promotion = promotionsOptional.get();
                    promotion.setAtiva(false);
                    promotionRepository.save(promotion);
                }
            }

            return productRepository.findAllProducts(store.getId());

        } catch (CustomException e) {
            throw e;
        } catch (Exception e) {
            System.err.println("Error service: " + e.getMessage());
            throw new CustomException("Problemas ao editar as informações do produto.");
        }
    }

    public List<SellerProductResponse> deleteProduct(Long id)throws Exception{
        try{
            Optional<Products> produtoOptional = productRepository.findById(id);
            produtoOptional.ifPresent(produto -> productRepository.delete(produto));
            Usuario usuario = utils.getUsuario();
            Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
            return productRepository.findAllProducts(storesOptional.get().getId());
        }catch (Exception e){
            System.err.println("Error service: " + e.getMessage());
            throw new CustomException("Problemas ao deletar o produto.\nTentar de novo mais tarde");
        }
    }

    public List<AppPaymentMethodResponse> ativePaymentMethod(Long id,Boolean ative)throws Exception{
        try {
            Usuario usuario = utils.getUsuario();
            Optional<PaymentMethod> optionalPaymentMethod = paymentMethodRepository.findById(id);
            if (optionalPaymentMethod.isPresent()){
                PaymentMethod paymentMethod = optionalPaymentMethod.get();
                paymentMethod.setAtive(ative);
                PaymentMethod response = paymentMethodRepository.save(paymentMethod);
                if (response.getAtive().equals(ative)){
                    List<PaymentMethod> paymentMethodList = paymentMethodRepository.findAll();
                    if (paymentMethodList.isEmpty()){
                        return new ArrayList<>();
                    }
                    return paymentMethodList.stream().map(pm -> new AppPaymentMethodResponse(
                            pm.getId(),
                            pm.getNome().getDescricao(),
                            pm.getDescription(),
                            pm.getAtive()
                    )).collect(Collectors.toList());
                }else{
                    throw new CustomException(ative ? "Não foi possível habilitar o método de pagamento" : "Não foi possível desabilitar o método de pagamento");
                }
            }else{
                throw new CustomException("Método de pagamento não encontrado");
            }
        }catch (Exception e){
            System.err.println("Error service: " + e.getMessage());
            throw new CustomException(ative ? "Problemas habilitar o método de pagamento" : "Problemas ao desabilitar o método de pagamento");
        }
    }

    public SellerDashboardResponse getStoreDashboard(Integer dias)throws Exception{
        try {
            Usuario usuario = utils.getUsuario();
            Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
            Stores stores = new Stores();
            if (storesOptional.isPresent()){
                stores = storesOptional.get();
            }

            // 2. Calcula o Alerta de Estoque (estoque <= 5)
            Integer lowStockCount = productRepository.countLowStockByStore(stores.getId());

            // 3. Calcula a Média de Avaliações
            Double averageRating = reviewsRepository.getAverageRatingByStore(stores.getId());

            // 4. Busca dados do gráfico (Vendas 7 dias)
            List<Object[]> chartDataRaw = orderRepository.findSalesChartData(stores.getId(), dias);
            List<SellerSalesDataDto> salesChart = chartDataRaw.stream()
                    .map(row -> new SellerSalesDataDto((String) row[0], (Double) row[1]))
                    .toList();

            // 5. Busca pedidos recentes
            List<Orders> recentOrdersList = orderRepository.findTop5ByStoreOrderByCreatedAtDesc(stores);
            List<SellerRecentOrderDto> recentOrders = recentOrdersList.stream()
                    .map(o -> new SellerRecentOrderDto(
                            o.getOrderNumber(),
                            o.getStatus(),
                            o.getCustomer().getName(),
                            o.getTotalValue()
                    )).toList();

            // 6. Retorna o DTO com os nomes dos campos batendo com o seu Dashboard
            return new SellerDashboardResponse(
                    orderRepository.sumTotalSalesByStore(stores.getId()), //stores.getBalance(), // R$ 48.290 (seu campo balance)
                    orderRepository.countActiveOrders(stores.getId()), // Pedidos ativos
                    lowStockCount,                // 7 (Calculado agora)
                    averageRating != null ? averageRating : 0.0, // 4.8 (Calculado agora)
                    salesChart,
                    recentOrders
            );
        }catch (Exception e){
            System.err.println(e.getMessage() + " - " + e.getLocalizedMessage());
            throw new CustomException("Não foi possível buscar seu historico");
        }
    }

    public List<SellerOrderResponse> findOrdersSeller()throws Exception{
        try {
            Usuario usuario = utils.getUsuario();
            Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
            Stores stores = new Stores();
            if (storesOptional.isPresent()){
                stores = storesOptional.get();
            }else{
                throw new CustomException("Loja não encontrada");
            }

            List<SellerOrderDb> rawOrders = orderRepository.findOrdersSeller(stores.getId());

            return rawOrders.stream().map(db -> {
                try {
                    List<SellerOrderItemResponse> items = new ArrayList<>();

                    if (db.orderItens() != null && !db.orderItens().isBlank()) {
                        items = objectMapper.readValue(
                                db.orderItens(),
                                new TypeReference<List<SellerOrderItemResponse>>() {}
                        );
                    }
                    return new SellerOrderResponse(
                            Long.valueOf(db.id().toString()),
                            db.orderNumber(),
                            db.data(),
                            db.valueTotal() != null ? db.valueTotal().doubleValue() : 0.0,
                            db.status(),
                            db.paymentMethod(),
                            db.customerName(),
                            db.customerAddress(),
                            items // Retorna a lista (vazia ou populada)
                    );
                } catch (Exception e) {
                    System.err.println("Erro dentro do try da lista: " + e.getMessage());
                    throw new CustomException("Erro ao buscar seus pedidos");
                }
            }).toList();
        }catch (Exception e){
            System.err.println(e.getMessage() + " - " + e.getLocalizedMessage());
            throw new CustomException("Não foi possível buscar os pedidos");
        }
    }

    @Transactional
    public void sendOrderToUser(Long orderId, String orderNumber)throws Exception{
        try {
            Usuario usuario = utils.getUsuario();
            Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
            Stores stores = new Stores();
            if (storesOptional.isPresent()){
                stores = storesOptional.get();
            }else{
                throw new CustomException("Loja não encontrada");
            }

            Optional<Orders> optionalOrders = orderRepository.findByIdAndStore(orderId, stores);
            Orders orders = new Orders();
            if (optionalOrders.isPresent()){
                orders = optionalOrders.get();
            }else{
                throw new CustomException("Pedido não encontrado");
            }
            if (orders.getOrderNumber().equals(orderNumber)){
                orders.setStatus("ENVIADO");
                orders.setCreatedAtSend(LocalDateTime.now());
                Orders response = orderRepository.save(orders);
                if (!response.getStatus().equals("ENVIADO")){
                    throw new CustomException("Não foi possível marcar o pedido como enviado");
                }
            }else{
                throw new CustomException("Ordem não relacionada com sua loja");
            }
        }catch (Exception e){
            System.err.println(e.getMessage() + " - " + e.getLocalizedMessage());
            throw new CustomException("Não foi possível marcar seu pedido como enviado");
        }
    }

    @Transactional
    public ResponseEntity<?> ativeStore(Boolean ativeStore)throws Exception{
        try {
            Usuario usuario = utils.getUsuario();
            Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
            Stores stores = new Stores();
            if (storesOptional.isPresent()){
                stores = storesOptional.get();
            }else{
                throw new CustomException("Loja não encontrada");
            }
            stores.setAtive(ativeStore);
            Stores response = storesRepository.save(stores);
            return ResponseEntity.ok(new UserTokenDtoResponse(
                    usuario.getName(),
                    usuario.getRole(),
                    usuario.getAvatar(),
                    usuario.getEmail(),
                    usuario.getTaxId(),
                    jwtService.generateToken(usuario, usuario.getRole().name()),
                    response.getNomeLoja(),
                    response.getAtive(),
                    usuario.getEndereco(),
                    usuario.getTelefone(),
                    response.getAlertEmail(),
                    response.getAlertPushNotification()
            ));
        }catch (Exception e){
            System.err.println(e.getMessage() + " - " + e.getLocalizedMessage());
            throw new CustomException("Não foi possível mudar o status da loja");
        }
    }
}
