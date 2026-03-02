package jabp_dev.Delivery.api.controller;


import com.mercadopago.exceptions.MPApiException;
import com.mercadopago.exceptions.MPException;
import jabp_dev.Delivery.api.dto.request.GerarPixRequest;
import jabp_dev.Delivery.api.dto.response.GerarPixResponse;
import jabp_dev.Delivery.api.dto.response.MetodosPagamentoResponse;
import jabp_dev.Delivery.api.service.PagamentoService;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@AllArgsConstructor
@RequestMapping("/pagamento")
public class PagamentoController {

    private PagamentoService pagamentoService;

    @GetMapping("/listarMetodosPagamento")
    public List<MetodosPagamentoResponse> listarMetodosPagamento(){
        return pagamentoService.lisatarMetodosPagamento();
    }

    @PostMapping("/gerarPix")
    public GerarPixResponse gerarPix(@RequestBody GerarPixRequest request) throws MPException, MPApiException {
        return pagamentoService.gerarPix(request);
    }
}
