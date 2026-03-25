package jabp_dev.Delivery.api.service;

import jabp_dev.Delivery.api.dto.response.entregador.EntregadorFinalizarPedido;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorManagerDto;
import jabp_dev.Delivery.api.dto.response.entregador.EntregadorPedidoProdutoResponse;
import jabp_dev.Delivery.api.dto.response.entregador.RelatoriosTotaisPedidosEntregador;
import jabp_dev.Delivery.api.entity.Pedido;
import jabp_dev.Delivery.api.entity.PedidosRecusadosEntregador;
import jabp_dev.Delivery.api.entity.Usuario;
import jabp_dev.Delivery.api.exception.ErrorException;
import jabp_dev.Delivery.api.repositorios.PedidoRepository;
import jabp_dev.Delivery.api.repositorios.PedidosRecusadosEntregadorRepository;
import jabp_dev.Delivery.utils.UtilsService;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@AllArgsConstructor
public class EntregadorService {

    private PedidoRepository pedidoRepository;
    private UtilsService utilsService;
    private PedidosRecusadosEntregadorRepository pedidosRecusadosEntregadorRepository;

    public List<EntregadorPedidoProdutoResponse> listarPedidos(List<Long> idsPedidos){
        return pedidoRepository.buscarPorIdsPedidos(idsPedidos);
    }

    @Transactional
    public void aceitarEntrega(List<Long> idsPedidos){

        for (Long pedidoId : idsPedidos){
            Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
            if (pedidoOptional.isPresent()){
                Pedido pedido = pedidoOptional.get();
                if (pedido.getEntregador() == null){
                    Usuario usuario = utilsService.getUsuario();
                    pedido.setEntregador(usuario);
                    Pedido response = pedidoRepository.save(pedido);
                    if (response.getEntregar() == null){
                        throw new ErrorException("Não foi possível aceitar o pedido");
                    }
                }
            }
        }
    }

    @Transactional
    public void recusarEntrega(List<Long> idsPedidos){
        Usuario usuario = utilsService.getUsuario();
        for (Long pedidoId : idsPedidos){
            Optional<Pedido> pedido = pedidoRepository.findById(pedidoId);
            if (pedido.isPresent()){
                PedidosRecusadosEntregador recusa = PedidosRecusadosEntregador.builder()
                        .entregador(usuario)
                        .pedido(pedido.get())
                        .dataCancelamento(LocalDateTime.now())
                        .build();
                pedidosRecusadosEntregadorRepository.save(recusa);
            }
        }
    }

    public List<EntregadorPedidoProdutoResponse> pedidosAceitos(){
        Usuario entregador = utilsService.getUsuario();
        return pedidoRepository.buscarPedidosAceitos(entregador.getId(), "Pronto");
    }

    public List<EntregadorPedidoProdutoResponse> pedidosEmRota(){
        Usuario entregador = utilsService.getUsuario();
        return pedidoRepository.buscarPedidosAceitos(entregador.getId(), "Caminho");
    }

    public RelatoriosTotaisPedidosEntregador pedidosEntregadorTotais(){
        Usuario entregador = utilsService.getUsuario();
        return pedidoRepository.pedidosEntregadorTotais(entregador.getId());
    }


    public void liberarPedidos(List<Long> idsPedidos){
        Usuario usuario = utilsService.getUsuario();
        for (Long pedidoId : idsPedidos){
            Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedidoId);
            if (pedidoOptional.isPresent()){
                Pedido pedido = pedidoOptional.get();
                if (!pedido.getStatus().equals("Caminho")){
                    throw new ErrorException("O pedido " + pedido.getCodigo() + " não foi liberado");
                }
            }
        }
    }

    @Transactional
    public void entregarPedido(EntregadorFinalizarPedido pedido){
        Usuario usuario = utilsService.getUsuario();
        Optional<Pedido> pedidoOptional = pedidoRepository.findById(pedido.idPedido());
        if (pedidoOptional.isPresent() ){
            if (pedidoOptional.get().getCodigo().equals(pedido.codigo())){
                Pedido recusa = pedidoOptional.get();
                recusa.setDateFinalizacao(LocalDateTime.now());
                recusa.setStatus("Finalizado");
                recusa.setStatusPagamento("Aprovado");
                pedidoRepository.save(recusa);
            }else{
                throw new ErrorException("O código informado não esta correto");
            }

        }
    }

}
