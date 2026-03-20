package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.entregador.CoordenadasRequest;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorManagerDto;
import org.springframework.stereotype.Component;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Component
public class EntregadorManager {

    private final Map<EntregadorManagerDto, CoordenadasRequest> entregadorOnlie = new ConcurrentHashMap<>();

    public void atualizarLocalizacao(String usuario, String status, Double lat, Double lng){
        entregadorOnlie.put(new EntregadorManagerDto(usuario, status), new CoordenadasRequest(lat,lng));
    }

    public void removerEntregador(String usuario){
        entregadorOnlie.remove(usuario);
    }

    public void mudaStatusEntregador(String usuario, String status){
        entregadorOnlie.replace(new EntregadorManagerDto(usuario, status), new CoordenadasRequest(0.0,0.0));
    }

    public Map<EntregadorManagerDto,CoordenadasRequest> getEntregadorOnlie(){
        return entregadorOnlie;
    }
}
