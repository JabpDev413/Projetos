package jabp.dev.gmail.com.innamoratoapi.core.services;

import com.mercadopago.MercadoPagoConfig;
import com.mercadopago.client.common.IdentificationRequest;
import com.mercadopago.client.payment.PaymentClient;
import com.mercadopago.client.payment.PaymentCreateRequest;
import com.mercadopago.client.payment.PaymentPayerRequest;
import com.mercadopago.core.MPRequestOptions;
import com.mercadopago.exceptions.MPApiException;
import com.mercadopago.exceptions.MPException;
import com.mercadopago.resources.payment.Payment;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestPix;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestProdutoQuantidade;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponsePix;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponsePixStatus;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Mesa;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Pedido;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.PedidoProduto;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Produto;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.MesaRepository;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.PedidoRepository;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.ProdutoRespository;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.*;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service
@AllArgsConstructor
public class PaymentServicos {
    private ServicosGeral servicosGeral;
    private PedidoRepository pedidoRepository;
    private MesaRepository mesaRepository;
    private ProdutoRespository produtoRespository;



    public ResponsePix pagarPix(RequestPix body)throws MPException, MPApiException {
        String accessToken = "APP_USR-14621634747990-112615-32ae2f5d6fac02e55588c7a4ef95b84d-1173608349";
        try {
            MercadoPagoConfig.setAccessToken(accessToken);
            String idempotencyKey = "pix_" + System.currentTimeMillis();
            Map<String,String> customHeaders = new HashMap<>();
            customHeaders.put("x-idempotency-key", idempotencyKey);

            MPRequestOptions mpRequestOptions = MPRequestOptions.builder()
                    .customHeaders(customHeaders)
                    .build();

            PaymentClient paymentClient = new PaymentClient();

            PaymentCreateRequest paymentCreateRequest = PaymentCreateRequest.builder()
                    .transactionAmount(new BigDecimal(String.valueOf(body.valor())))
                    .description(body.descricao())
                    .paymentMethodId("pix")
                    .dateOfExpiration(OffsetDateTime.now(ZoneOffset.of("-03:00")).plusMinutes(30))
                    .payer(
                            PaymentPayerRequest.builder()
                                    .email(body.email())
                                    .firstName(body.nome())
                                    .identification(
                                            IdentificationRequest.builder()
                                                    .type("CPF")
                                                    .number("80233616942")
                                                    .build()
                                    )
                                    .build()
                    )
                    .build();

            Payment payment = paymentClient.create(paymentCreateRequest,mpRequestOptions);
            salvaPedido(body.valor().floatValue(),body.produtosQuantidade());

            return new ResponsePix(
                    payment.getPointOfInteraction()
                            .getTransactionData()
                            .getQrCode(),
                    payment.getPointOfInteraction()
                            .getTransactionData()
                            .getQrCodeBase64(),
                    payment.getId()
            );
        }catch (MPException e){
            throw new CustomException("MPException, erro no mp: " + e.getMessage());
        }catch (MPApiException e){
            throw new CustomException("MPApiException, erro na api: " + e.getMessage() + " \n " + "Status: " + e.getApiResponse().getStatusCode() + " \n " + "Content: " + e.getApiResponse().getContent());
        }
    }


        public ResponsePixStatus statusPix(Long paymentId){
             String accessToken = "APP_USR-14621634747990-112615-32ae2f5d6fac02e55588c7a4ef95b84d-1173608349";
        try {
            MercadoPagoConfig.setAccessToken(accessToken);
            PaymentClient paymentClient = new PaymentClient();
            Payment payment = paymentClient.get(paymentId);
            if (payment.getStatus().equals("approved")){
                Mesa mesa = servicosGeral.getUsuario();
                Optional<Pedido> pedido = pedidoRepository.findByMesa(mesa.getId());
                Pedido response = pedido.get();
                response.setStatusPayment("Aprovado");
                pedidoRepository.save(response);
            }
            return new ResponsePixStatus(payment.getStatus());
        }catch (MPException e){
            throw new CustomException("MPException, erro no mp: " + e.getMessage());
        }catch (MPApiException e){
            throw new CustomException("MPApiException, erro na api: " + e.getMessage() + " \n " + "Status: " + e.getApiResponse().getStatusCode() + " \n " + "Content: " + e.getApiResponse().getContent());
        }

    }

    public void teste(RequestPix  body){
        salvaPedido(body.valor().floatValue(),body.produtosQuantidade());
    }

    @Transactional
    private void salvaPedido(Float vlTotal, List<RequestProdutoQuantidade> produtosQuantidade) {

        Mesa mesa = servicosGeral.getUsuario();

        Random random = new Random();
        int codigo;
        codigo = 1000 + random.nextInt(9000);
        String nrPedidoStr = String.valueOf(codigo + mesa.getId());

        Long nrPedido = Long.parseLong(nrPedidoStr);

        Pedido pedido = Pedido.builder()
                .nrPedido(nrPedido)
                .data(LocalDate.now())
                .time(LocalTime.now())
                .status("Pendente")
                .vlTotal(vlTotal)
                .statusPayment("Pendente")
                .mesa(mesa)
                .build();

        List<PedidoProduto> itens = new ArrayList<>();

        for (RequestProdutoQuantidade item : produtosQuantidade) {

            Long produtoId = item.produtoId();
            Long quantidade = item.quantidade();

            Produto produto = produtoRespository.findById(produtoId)
                    .orElseThrow(() ->
                            new RuntimeException("Produto não encontrado: " + produtoId));

            PedidoProduto pedidoProduto = PedidoProduto.builder()
                    .pedido(pedido)
                    .produto(produto)
                    .quantidade(quantidade)
                    .build();

            itens.add(pedidoProduto);
        }

        pedido.setProdutos(itens);

        pedidoRepository.save(pedido);
    }


}
