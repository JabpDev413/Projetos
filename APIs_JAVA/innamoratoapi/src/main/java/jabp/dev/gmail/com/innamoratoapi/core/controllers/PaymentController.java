package jabp.dev.gmail.com.innamoratoapi.core.controllers;

import com.mercadopago.exceptions.MPApiException;
import com.mercadopago.exceptions.MPException;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Request.RequestPix;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponsePix;
import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.ResponsePixStatus;
import jabp.dev.gmail.com.innamoratoapi.core.services.PaymentServicos;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/payment")
@AllArgsConstructor
public class PaymentController {

    private PaymentServicos paymentServicos;

    @PostMapping("/buscar/copi-cola")
    public ResponsePix pagarPix(@RequestBody RequestPix  body)throws MPException, MPApiException {
        return paymentServicos.pagarPix(body);
    }

    @GetMapping("/pix-status")
    public ResponsePixStatus statusPix(@RequestParam Long paymentId){
        return paymentServicos.statusPix(paymentId);
    }

    @PostMapping("/teste")
    public void teste(@RequestBody RequestPix  body) {
        paymentServicos.teste(body);
    }
}
