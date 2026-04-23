package devJapb.Ecommerce.api.services;

import com.fasterxml.jackson.annotation.JsonIgnore;
import devJapb.Ecommerce.api.dto.request.SellerAddProductRequest;
import devJapb.Ecommerce.api.dto.responses.SellerProductResponse;
import devJapb.Ecommerce.api.entity.*;
import devJapb.Ecommerce.api.enuns.CategoriaEnum;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.repository.CategoriaRepository;
import devJapb.Ecommerce.api.repository.ProductRepository;
import devJapb.Ecommerce.api.repository.PromotionRepository;
import devJapb.Ecommerce.api.repository.StoresRepository;
import devJapb.Ecommerce.api.utils.Utils;
import jakarta.persistence.Column;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

@Service
@AllArgsConstructor
public class SellerService {

    private ProductRepository productRepository;
    private PromotionRepository promotionRepository;
    private Utils utils;
    private StoresRepository storesRepository;
    private CategoriaRepository categoriaRepository;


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
                                promotionRepository.save(promotions);
                            }
                        }else{
                            Promotions promotions = new Promotions();
                            promotions.setAtiva(true);
                            promotions.setPrice(price);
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
}
