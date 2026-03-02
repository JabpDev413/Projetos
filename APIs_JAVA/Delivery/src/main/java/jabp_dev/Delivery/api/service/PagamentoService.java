package jabp_dev.Delivery.api.service;


import com.mercadopago.MercadoPagoConfig;
import com.mercadopago.client.common.IdentificationRequest;
import com.mercadopago.client.payment.PaymentClient;
import com.mercadopago.client.payment.PaymentCreateRequest;
import com.mercadopago.client.payment.PaymentPayerRequest;
import com.mercadopago.core.MPRequestOptions;
import com.mercadopago.exceptions.MPApiException;
import com.mercadopago.exceptions.MPException;
import com.mercadopago.resources.payment.Payment;
import jabp_dev.Delivery.api.dto.request.GerarPixRequest;
import jabp_dev.Delivery.api.dto.response.GerarPixResponse;
import jabp_dev.Delivery.api.dto.response.MetodosPagamentoResponse;
import jabp_dev.Delivery.api.entity.MetodosPagamento;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.MetodosPagamentoRepository;
import jabp_dev.Delivery.utils.UtilsService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service
@AllArgsConstructor
public class PagamentoService {

    private MetodosPagamentoRepository metodosPagamentoRepository;
    private UtilsService utilsService;

    public List<MetodosPagamentoResponse> lisatarMetodosPagamento(){
        List<MetodosPagamento> metodosPagamentos = metodosPagamentoRepository.findAll();

        List<MetodosPagamentoResponse> response = new ArrayList<>();

        for (MetodosPagamento metodo : metodosPagamentos) {
            String sigla = gerarSigla(metodo.getMetodo());

            response.add(new MetodosPagamentoResponse(
                    metodo.getId(),
                    metodo.getMetodo(),
                    sigla
            ));
        }
        return response;
    }

    private String gerarSigla(String nome) {
        if (nome == null || nome.isBlank()) return "";

        Set<String> ignorar = Set.of("de","da","do","dos","das","e");

        StringBuilder sigla = new StringBuilder();

        for (String palavra : nome.toLowerCase().split("\\s+")) {
            if (!ignorar.contains(palavra)) {
                sigla.append(Character.toUpperCase(palavra.charAt(0)));
            }
        }

        return sigla.toString();
    }

    public GerarPixResponse gerarPix(GerarPixRequest request)throws MPException, MPApiException {
        try {
            MercadoPagoConfig.setAccessToken("APP_USR-14621634747990-112615-32ae2f5d6fac02e55588c7a4ef95b84d-1173608349");

            String idempotencyKey = "pix_" + System.currentTimeMillis();
            ZonedDateTime expiration = ZonedDateTime.now().plusMinutes(5);

            Map<String,String> customHeaders = new HashMap<>();
            customHeaders.put("x-idempotency-key", idempotencyKey);

            MPRequestOptions requestOptions = MPRequestOptions.builder().build();

            PaymentClient client = new PaymentClient();

            PaymentCreateRequest paymentCreateRequest = PaymentCreateRequest.builder()
                    .transactionAmount(new BigDecimal(String.valueOf(request.valor())))
                    .description(request.descricao())
                    .paymentMethodId("pix")
                    .dateOfExpiration(OffsetDateTime.now(ZoneOffset.of("-03:00")).plusMinutes(5))
                    .payer(PaymentPayerRequest.builder()
                            .email("emailTeste@gmail.com")
                            .firstName("Teste")
                            .identification(
                                    IdentificationRequest.builder().type("CPF").number("80233616942").build()
                            )
                            .build())
                    .build();
            Payment payment = client.create(paymentCreateRequest,requestOptions);
            return new GerarPixResponse(
                    payment.getPointOfInteraction()
                            .getTransactionData()
                            .getQrCode(),
                    payment.getPointOfInteraction()
                            .getTransactionData()
                            .getQrCodeBase64(),
                    payment.getId()
            );
        }catch (MPApiException e){
            System.out.println("==== ERRO MERCADO PAGO ====");
            System.out.println("Status: " + e.getApiResponse().getStatusCode());
            System.out.println("Content: " + e.getMessage());
            System.out.println("Content: " + Arrays.toString(e.getStackTrace()));
            System.out.println("===========================");
            throw new ErrorException("Erro interno");
        }
    }


}
