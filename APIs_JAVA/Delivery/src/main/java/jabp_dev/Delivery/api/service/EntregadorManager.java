package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.entregador.CoordenadasRequest;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorManagerDto;
import org.springframework.stereotype.Component;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.stream.Collectors;

@Component
public class EntregadorManager {

    private final Map<EntregadorManagerDto, CoordenadasRequest> entregadorOnlie = new ConcurrentHashMap<>();

    public void atualizarLocalizacao(String usuario, String status, Double lat, Double lng){
        entregadorOnlie.put(new EntregadorManagerDto(usuario, status), new CoordenadasRequest(lat,lng));
    }

    public void removerEntregador(String usuario){
        entregadorOnlie.remove(usuario);
    }

//    public void mudaStatusEntregador(String usuario, String status){
//        entregadorOnlie.replace(new EntregadorManagerDto(usuario, status), new CoordenadasRequest(0.0,0.0));
//    }
    public void mudaStatusEntregador(String email, String novoStatus) {
    // 1. Localiza a chave antiga (que tem o mesmo email mas status possivelmente diferente)
    EntregadorManagerDto chaveAntiga = entregadorOnlie.keySet().stream()
            .filter(e -> e.entregador().equals(email)) // assume-se que 'usuario' é o email
            .findFirst()
            .orElse(null);

    if (chaveAntiga != null) {
        // 2. Remove a entrada antiga
        entregadorOnlie.remove(chaveAntiga);
        // 3. Insere a nova com o status atualizado
        entregadorOnlie.put(new EntregadorManagerDto(email, novoStatus), new CoordenadasRequest(0.0, 0.0));
    }
}

    public Map<EntregadorManagerDto,CoordenadasRequest> getEntregadorOnlie(){
        return entregadorOnlie.entrySet()
                .stream()
                .filter(entry -> entry.getKey().status().equals("ONLINE"))
                .collect(Collectors.toMap(Map.Entry::getKey, Map.Entry::getValue));
    }

    public EntregadorManagerDto getEntregadorBloqueado(){
        return entregadorOnlie.keySet().stream().filter(e -> e.status().equals("BLOQUEADO")).findFirst().orElse(null);
    }

    public EntregadorManagerDto getEntregadorOffline(){
        return entregadorOnlie.keySet().stream().filter(e -> e.status().equals("OFFLINE")).findFirst().orElse(null);
    }

    public EntregadorManagerDto getEntregadorEmRota(){
        return entregadorOnlie.keySet().stream().filter(e -> e.status().equals("EMROTA")).findFirst().orElse(null);
    }
}
