package devJapb.Ecommerce.api.services;

import devJapb.Ecommerce.api.dto.request.UsuarioRegistroDtoRequest;
import devJapb.Ecommerce.api.dto.responses.AppCategorysResponse;
import devJapb.Ecommerce.api.dto.responses.AppPaymentMethodResponse;
import devJapb.Ecommerce.api.dto.responses.UserTokenDtoResponse;
import devJapb.Ecommerce.api.entity.Categoria;
import devJapb.Ecommerce.api.entity.PaymentMethod;
import devJapb.Ecommerce.api.entity.Stores;
import devJapb.Ecommerce.api.entity.Usuario;
import devJapb.Ecommerce.api.enuns.RoleEnum;
import devJapb.Ecommerce.api.exceptions.CustomException;
import devJapb.Ecommerce.api.repository.CategoriaRepository;
import devJapb.Ecommerce.api.repository.PaymentMethodRepository;
import devJapb.Ecommerce.api.repository.StoresRepository;
import devJapb.Ecommerce.api.repository.UsuarioRepository;
import devJapb.Ecommerce.api.utils.JwtService;
import devJapb.Ecommerce.api.utils.Utils;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class AppService {

    private CategoriaRepository categoriaRepository;
    private Utils utils;
    private StoresRepository storesRepository;
    private UsuarioRepository  usuarioRepository;
    private JwtService jwtService;
    private PaymentMethodRepository paymentMethodRepository;

    public List<AppCategorysResponse> findAllCategorys()throws Exception{
        try {
            List<AppCategorysResponse> response = new ArrayList<>();
            List<Categoria> categoriaList = categoriaRepository.findAll();
            if (categoriaList.isEmpty()){
                return new ArrayList<>();
            }
            return categoriaList.stream().map(categoria -> new AppCategorysResponse(
                    categoria.getId(),
                    categoria.getNome().getDescricao(),
                    categoria.getDescription()
            )).collect(Collectors.toList());
        }catch (Exception e){
            throw new CustomException("Erro ao buscar categorias");
        }
    }

    public ResponseEntity<?> editUsuario(UsuarioRegistroDtoRequest request)throws Exception{
        try {
            Stores store = new Stores();
            Usuario usuario = utils.getUsuario();
            String foto = "";
            if (!request.avatar().isEmpty()){
                foto = utils.salvarFotoUserBase64(request.avatar(),"C:/Users/jorge.prado/Downloads/pessoais/Projetos/E-commerce-fotos/user", usuario.getId(),usuario.getName());
                usuario.setAvatar(foto);
                usuarioRepository.save(usuario);
            }
            if (usuario.getRole().name().equals("SELLER")){
                Optional<Stores> storesOptional = storesRepository.findBySeller(usuario);
                if (storesOptional.isPresent()){

                    store = storesOptional.get();
                    usuario.setName    (request.name());
                    usuario.setEmail   (request.email());
                    usuario.setEndereco(request.endereco());
                    usuario.setTelefone(request.telefone());
                    store.setNomeLoja  (request.nomeLoja());
                    store.setAlertEmail(request.alertEmail());
                    store.setAlertPushNotification(request.alertPushNotification());
                    Usuario response = usuarioRepository.save(usuario);
                    Stores storesResponse = storesRepository.save(store);
                    System.err.println("entrou: " + storesResponse.getAlertEmail() + " - " + storesResponse.getAlertPushNotification());
                    return ResponseEntity.ok(
                            new UserTokenDtoResponse(
                                    response.getName(),
                                    response.getRole(),
                                    response.getAvatar(),
                                    response.getEmail(),
                                    response.getTaxId(),
                                    jwtService.generateToken(response, response.getRole().name()),
                                    storesResponse.getNomeLoja(),
                                    storesResponse.getAtive(),
                                    response.getEndereco(),
                                    response.getTelefone(),
                                    storesResponse.getAlertEmail(),
                                    storesResponse.getAlertPushNotification()
                            ));
                }else{
                    throw new CustomException("Erro ao editar seu dados.\nLoja não encontrada");
                }
            }else{

                usuario.setName    (request.name());
                usuario.setEmail   (request.email());
                usuario.setEndereco(request.endereco());
                usuario.setTelefone(request.telefone());
                Usuario response = usuarioRepository.save(usuario);
                return ResponseEntity.ok(
                        new UserTokenDtoResponse(
                                response.getName(),
                                response.getRole(),
                                response.getAvatar(),
                                response.getEmail(),
                                response.getTaxId(),
                                jwtService.generateToken(response, response.getRole().name()),
                                "",
                                true,
                                response.getEndereco(),
                                response.getTelefone(),
                                true,
                                true
                        ));
            }
        } catch (Exception e) {
            System.err.println(e.getMessage());
            throw new CustomException("Não foi possível editar seus dados");
        }
    }


    public List<AppPaymentMethodResponse> findAllPaymentMethod()throws Exception{
        try {
            List<AppPaymentMethodResponse> response = new ArrayList<>();
            List<PaymentMethod> paymentMethodList = paymentMethodRepository.findAll();
            if (paymentMethodList.isEmpty()){
                return new ArrayList<>();
            }
            return paymentMethodList.stream().map(paymentMethod -> new AppPaymentMethodResponse(
                    paymentMethod.getId(),
                    paymentMethod.getNome().getDescricao(),
                    paymentMethod.getDescription(),
                    paymentMethod.getAtive()
            )).collect(Collectors.toList());
        }catch (Exception e){
            throw new CustomException("Erro ao buscar metodos de pagamento");
        }
    }
}
