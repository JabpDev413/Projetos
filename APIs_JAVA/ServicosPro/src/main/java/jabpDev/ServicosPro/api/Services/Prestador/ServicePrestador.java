package jabpDev.ServicosPro.api.Services.Prestador;

import jabpDev.ServicosPro.api.Dto.Response.ResponsePedidosPrestador;
import jabpDev.ServicosPro.api.Dto.Response.ResponseUsuarioPrestador;
import jabpDev.ServicosPro.api.Entitys.Pedidos;
import jabpDev.ServicosPro.api.Entitys.Usuario;
import jabpDev.ServicosPro.api.Entitys.UsuarioPrestador;
import jabpDev.ServicosPro.api.Exceptions.CustomExeception.CustomException;
import jabpDev.ServicosPro.api.Repositorys.PedidosRepository;
import jabpDev.ServicosPro.api.Repositorys.RepositoryUsuarioPrestador;
import jabpDev.ServicosPro.api.Services.Geral.ServicosGeral;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class ServicePrestador {

    private RepositoryUsuarioPrestador repositoryUsuarioPrestador;
    private ServicosGeral servicosGeral;
    private PedidosRepository pedidosRepository;

    public List<ResponseUsuarioPrestador> buscarPrestadorPorCategoria(Long categoriaId){
        if (categoriaId == 0){
            throw new CustomException("Categoria não encontrada");
        }

        List<ResponseUsuarioPrestador> prestadorList = repositoryUsuarioPrestador.findByCategoria(categoriaId);
        return prestadorList.stream()
                .map(prestador ->{
                    return new ResponseUsuarioPrestador(
                            prestador.usuarioId(),
                            prestador.usuarioNome(),
                            prestador.categoriaId(),
                            prestador.categoriaNome(),
                            prestador.avaliacao(),
                            servicosGeral.getUrlInterna() + prestador.usuarioId() + "/" +prestador.foto()
                    );
                }).collect(Collectors.toList());
    }
    public List<ResponsePedidosPrestador> buscarPedidosProPrestador (){
        List<ResponsePedidosPrestador> response = pedidosRepository.findByStatus();
        return response.stream().map(pedido -> {
            String foto = "";
            if (pedido.fotoCliente() != null){
                foto = servicosGeral.getUrlInterna() + pedido. idCliente() + "/" + pedido.fotoCliente();
            }
            return new ResponsePedidosPrestador(
                    pedido.idPedido(),
                    pedido.prioridade(),
                    pedido.idCategoria(),
                    pedido.categoria(),
                    pedido.titulo(),
                    pedido.descricao(),
                    pedido.dataPublicacao(),
                    pedido.endereco(),
                    pedido.nomeCliente(),
                    pedido.telefone(),
                    foto,
                    pedido.idCliente(),
                    pedido.avalicao()
            );
        }).collect(Collectors.toList());
    }

    public ResponseEntity<?> aceitarPedido(Long idPedido){
        Usuario usuario = servicosGeral.getUsuario();
        Optional<Pedidos> pedidosOptional = pedidosRepository.findById(idPedido);
        if (pedidosOptional.isPresent() && pedidosOptional.get().getStatus().equals("Pendente")){
            Pedidos pedido = pedidosOptional.get();
            Optional<UsuarioPrestador> prestador = repositoryUsuarioPrestador.findByUsuario(usuario);
            if (prestador.isPresent()){
                pedido.setPrestador(prestador.get());
                pedido.setStatus("Andamento");
                pedido.setDataModificacao(LocalDate.now());
                pedidosRepository.save(pedido);
                return ResponseEntity.ok(200);
            }else{
                throw new CustomException("Prestador inativo");
            }
        }else{
            throw new CustomException("Pedido já foi aceito");
        }
    }

}
