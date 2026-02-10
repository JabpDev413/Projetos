package jabp.dev.gmail.com.innamoratoapi.core.services;

import jabp.dev.gmail.com.innamoratoapi.core.DTO.Response.*;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Mesa;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Modalidade;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Pedido;
import jabp.dev.gmail.com.innamoratoapi.core.Entity.Produto;
import jabp.dev.gmail.com.innamoratoapi.core.Exceptions.CustomException;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.MesaRepository;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.ModalidadeRepository;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.PedidoRepository;
import jabp.dev.gmail.com.innamoratoapi.core.Repositorys.ProdutoRespository;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class ClienteServico {
    private ModalidadeRepository modalidadeRepository;
    private ProdutoRespository produtoRespository;
    private ServicosGeral servicosGeral;
    private PedidoRepository pedidoRepository;
    private MesaRepository mesaRepository;

    public List<ResponseModalidadesCliente> buscarModalidadesCliente(){
        List<Modalidade> modalidades = modalidadeRepository.findAll();
        List<ResponseModalidadesCliente> response = modalidades.stream()
                .map(a -> {
                    return new ResponseModalidadesCliente(
                            a.getId(),
                            a.getNome()
                    );
                }).collect(Collectors.toList());
        return response;
    }

    public List<ResponseProdutoCliente>buscarProdutosModalidadesCliente(Long idModalidade){
        List<ResponseProdutoCliente> produtos =
                produtoRespository.findByAtivoTrue(idModalidade);

        return produtos;
    }

    public List<ResponseNrPedidoCliente> buscarNrPedidoCliente(){
        Mesa mesa = servicosGeral.getUsuario();
        Optional<Pedido> pedido = pedidoRepository.findByMesa(mesa.getId());

    }

    @Transactional
    public ResponseTokenCliente salvarMesa(String mesa){
        Optional<Mesa> mesaOptional = mesaRepository.findByMesa(mesa);
        if (mesaOptional.isPresent()){
            throw new CustomException("Mesa já adicionada: "+ mesaOptional);
        }
        Mesa mesa1 = Mesa.builder()
                .mesa(mesa)
                .build();
        Mesa response = mesaRepository.save(mesa1);
        if (response.getId() > 0){
            return new ResponseTokenCliente(servicosGeral.gerarTokenCliente(response.getMesa()), response.getMesa());
        }else{
            return new ResponseTokenCliente("","");
        }
    }
}