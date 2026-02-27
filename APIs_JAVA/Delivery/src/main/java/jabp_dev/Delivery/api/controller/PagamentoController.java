package jabp_dev.Delivery.api.controller;


import jabp_dev.Delivery.api.dto.response.MetodosPagamentoResponse;
import jabp_dev.Delivery.api.service.PagamentoService;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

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
}
