package jabpDev.ServicosPro.api.Services.Prestador;

import jabpDev.ServicosPro.api.Dto.Request.RequestFinalizarServico;
import jabpDev.ServicosPro.api.Dto.Response.ResponseClientePedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponsePedidosPrestador;
import jabpDev.ServicosPro.api.Dto.Response.ResponsePrestadorPedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponseUsuarioPrestador;
import jabpDev.ServicosPro.api.Entitys.*;
import jabpDev.ServicosPro.api.Exceptions.CustomExeception.CustomException;
import jabpDev.ServicosPro.api.Repositorys.PedidosRepository;
import jabpDev.ServicosPro.api.Repositorys.RepositoryAvaliacao;
import jabpDev.ServicosPro.api.Repositorys.RepositoryFotos;
import jabpDev.ServicosPro.api.Repositorys.RepositoryUsuarioPrestador;
import jabpDev.ServicosPro.api.Services.Geral.ServicosGeral;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.time.LocalDate;
import java.util.Base64;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@AllArgsConstructor
public class ServicePrestador {

    private RepositoryUsuarioPrestador repositoryUsuarioPrestador;
    private ServicosGeral servicosGeral;
    private PedidosRepository pedidosRepository;
    private RepositoryAvaliacao repositoryAvaliacao;
    private RepositoryFotos repositoryFotos;

    public List<ResponseUsuarioPrestador> buscarPrestadorPorCategoria(Long categoriaId){
        if (categoriaId == 0){
            throw new CustomException("Categoria não encontrada");
        }

        List<ResponseUsuarioPrestador> prestadorList = repositoryUsuarioPrestador.findByCategoria(categoriaId);

        return prestadorList.stream()
                .map(prestador ->{
                    Double avaliacao = repositoryAvaliacao.calcularAvaliacao(prestador.usuarioId());
                    return new ResponseUsuarioPrestador(
                            prestador.usuarioId(),
                            prestador.usuarioNome(),
                            prestador.categoriaId(),
                            prestador.categoriaNome(),
                            avaliacao,
                            servicosGeral.getUrlServer() + prestador.usuarioId() + "/" +prestador.foto()
                    );
                }).collect(Collectors.toList());
    }
    public List<ResponsePedidosPrestador> buscarPedidosProPrestador (){
        List<ResponsePedidosPrestador> response = pedidosRepository.findByStatus();
        return response.stream().map(pedido -> {
            String foto = "";
            if (pedido.fotoCliente() != null){
                foto = servicosGeral.getUrlServer() + pedido. idCliente() + "/" + pedido.fotoCliente();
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

    public List<ResponsePrestadorPedido> buscarPedidosCliente(String status){
        if (status.isEmpty()){
            throw new CustomException("Status do pedido no informado.");
        }
        Usuario usuario = servicosGeral.getUsuario();
        Optional<UsuarioPrestador> optionalUsuarioPrestador = repositoryUsuarioPrestador.findByUsuario(usuario);
        UsuarioPrestador usuarioPrestador = optionalUsuarioPrestador.get();
        if (status.equals("Andamento")){
            return pedidosRepository.findByAndamento(status,usuarioPrestador.getId());
        }else{
            return pedidosRepository.findByCancelado(status,usuarioPrestador.getId());
        }
    }

    public ResponseEntity<?> cancelarPedidoServico(Long idPedido){
        Optional<Pedidos> pedidosOptional = pedidosRepository.findById(idPedido);
        if (pedidosOptional.isPresent()){
            Pedidos pedidos = pedidosOptional.get();
            pedidos.setStatus("Cancelado");
            pedidos.setDataModificacao(LocalDate.now());
            Pedidos response = pedidosRepository.save(pedidos);
            if (!response.getStatus().equals("Cancelar")){
                throw new CustomException("Erro de conexão");
            }else{
                return ResponseEntity.ok(200);
            }
        }else{
            throw new CustomException("Pedido não encontrado");
        }
    }

    @Transactional
    public void finalizar(RequestFinalizarServico requestFinalizarServico){

        try {
            Optional<Pedidos> pedidosOptional= pedidosRepository.findById(requestFinalizarServico.idPedido());
            if (pedidosOptional.isPresent()){
                Pedidos pedidos = pedidosOptional.get();
                pedidos.setStatus("Finalizado");
                pedidos.setDataFinalizado(LocalDate.now());
                pedidosRepository.save(pedidos);
                Usuario usuario = servicosGeral.getUsuario();
                if (usuario.getTipoUsuario().equals("Cliente")){
                    Optional<UsuarioPrestador> usuarioPrestadorOptional = repositoryUsuarioPrestador.findById(pedidos.getPrestador().getId());
                    UsuarioPrestador usuarioPrestador = usuarioPrestadorOptional.get();
                    usuarioPrestador.setQtdeServicos(usuarioPrestador.getQtdeServicos()+1);
                    repositoryUsuarioPrestador.save(usuarioPrestador);
                    Avaliacao avaliacao = new Avaliacao();
                    avaliacao.setNota(requestFinalizarServico.avaliacao());
                    avaliacao.setUsuario(usuarioPrestador.getUsuario());
                    repositoryAvaliacao.save(avaliacao);
                }else{
                    Avaliacao avaliacao = new Avaliacao();
                    avaliacao.setNota(requestFinalizarServico.avaliacao());
                    avaliacao.setUsuario(pedidos.getCliente());
                    repositoryAvaliacao.save(avaliacao);
                }
                List<String> files = requestFinalizarServico.files();
                if (files != null && !files.isEmpty()){
                    int cont = 1;
                    String upLoadDir = new File(servicosGeral.getUrlServer() + usuario.getId()).getAbsolutePath();
                    File directory = new File(upLoadDir);
                    if (!directory.exists()){
                        boolean created = directory.mkdirs();
                        if (!created){
                            throw new CustomException("Imagens muito grandes");
                        }
                    }

                    for (String foto : files){
                        if (foto.contains(",")){
                            foto = foto.split(",")[1];
                        }
                        String nomeFoto = requestFinalizarServico.idPedido() + "-" + cont;
                        File destino = new File(directory,nomeFoto);
                        byte[] fotoBy = Base64.getDecoder().decode(foto);
                        try (OutputStream stream = new FileOutputStream(destino)){
                            stream.write(fotoBy);
                            FotoServico fotoServico = new FotoServico();
                            fotoServico.setUsuario(usuario);
                            fotoServico.setFoto(nomeFoto);
                            repositoryFotos.save(fotoServico);
                            cont++;
                        } catch (IOException e) {
                            throw new CustomException("Error ao salvar foto "+e.getMessage());
                        }
                    }
                }

            }else{
                throw new CustomException("Serviço não encontrado");
            }

        }catch (CustomException e){
            throw new CustomException(e.getMessage());
        }
    }

}
