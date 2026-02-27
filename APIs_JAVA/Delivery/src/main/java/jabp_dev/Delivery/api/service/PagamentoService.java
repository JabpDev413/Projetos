package jabp_dev.Delivery.api.service;


import jabp_dev.Delivery.api.dto.response.MetodosPagamentoResponse;
import jabp_dev.Delivery.api.entity.MetodosPagamento;
import jabp_dev.Delivery.api.repositorios.MetodosPagamentoRepository;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

@Service
@AllArgsConstructor
public class PagamentoService {

    private MetodosPagamentoRepository metodosPagamentoRepository;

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
}
