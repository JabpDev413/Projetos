package jabpDev.ServicosPro.api.Services.Geral;

import jabpDev.ServicosPro.api.Dto.Request.RequestClienteCriarPedido;
import jabpDev.ServicosPro.api.Dto.Request.RequestFinalizarServico;
import jabpDev.ServicosPro.api.Dto.Response.ResponseClientePedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponseClienteTimeLine;
import jabpDev.ServicosPro.api.Dto.Response.ResponseUsuario;
import jabpDev.ServicosPro.api.Entitys.*;
import jabpDev.ServicosPro.api.Exceptions.CustomExeception.CustomException;
import jabpDev.ServicosPro.api.Repositorys.*;
import jakarta.persistence.Column;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.transaction.Transactional;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.Files;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.*;

@Service
@AllArgsConstructor
public class ServiceUsuario {

    private RepositoryCategorias repositoryCategorias;
    private ServicosGeral servicosGeral;
    private PedidosRepository pedidosRepository;
    private RepositoryUsuarioPrestador repositoryUsuarioPrestador;
    private RepositoryAvaliacao repositoryAvaliacao;
    private RepositoryFotos repositoryFotos;


    public ResponseUsuario buscarDadosUsuario(){
        Usuario usuario = servicosGeral.getUsuario();
        Double avaliacao = repositoryAvaliacao.calcularAvaliacao(usuario.getId());
        if (usuario.getTipoUsuario().equals("Cliente")){
            String foto = "";
            if (usuario.getFoto() != null){
                foto = servicosGeral.getUrlServer() + usuario.getId() + "/" + usuario.getFoto();
            }
            return new ResponseUsuario(
                    usuario.getId(),
                    usuario.getNome(),
                    usuario.getEmail(),
                    foto.isEmpty() ? usuario.getFoto() : foto,
                    usuario.getTipoUsuario(),
                    usuario.getTipoPessoa(),
                    usuario.getDataNascimento(),
                    usuario.getTelefone(),
                    usuario.getEndereco(),
                    0L,
                    "",
                    avaliacao,
                    0L

            );
        }else{
            Optional<Categorias> categorias = repositoryCategorias.findById(usuario.getCategoriaPrestador().getId());
            String foto = "";
            if (usuario.getFoto() != null){
                foto = servicosGeral.getUrlServer() + usuario.getId() + "/" + usuario.getFoto();
            }
            Optional<UsuarioPrestador> usuarioPrestador = repositoryUsuarioPrestador.findByUsuario(usuario);
            return new ResponseUsuario(
                    usuario.getId(),
                    usuario.getNome(),
                    usuario.getEmail(),
                    foto.isEmpty() ? usuario.getFoto() : foto,
                    usuario.getTipoUsuario(),
                    usuario.getTipoPessoa(),
                    usuario.getDataNascimento(),
                    usuario.getTelefone(),
                    usuario.getEndereco(),
                    categorias.get().getId(),
                    categorias.get().getNome(),
                    avaliacao,
                    usuarioPrestador.get().getQtdeServicos().longValue()
            );
        }

    }

    public void clientSalvarServico(RequestClienteCriarPedido body){
        try{
            if (body.idCategoria() == 0) {
                throw new CustomException("Categoria não informada.");
            }
            if (body.titulo().isEmpty()) {
                throw new CustomException("Titulo não informado.");
            }
            if (body.descricao().isEmpty()) {
                throw new CustomException("Descrição não informada.");
            }
            if (body.endereco().isEmpty()) {
                throw new CustomException("Endereço não informado.");
            }
            Usuario cliente = servicosGeral.getUsuario();
            Long qtdePedido = pedidosRepository.findByClienteAndStatus(cliente.getId(), "Pendente");
            if (qtdePedido != null && qtdePedido >= 5) {
                throw new CustomException("Você já possui 1 (um) pedido Pendente.");
            } else {
                Optional<Categorias> categoria = repositoryCategorias.findById(body.idCategoria());
                if (!categoria.isPresent()) {
                    throw new CustomException("Categoria não encontrada.");
                }
                Pedidos pedidos = Pedidos.builder()
                        .categoria(categoria.get())
                        .cliente(cliente)
                        .titulo(body.titulo())
                        .descricao(body.descricao())
                        .dataPublicacao(LocalDate.now())
                        .horaPublicacao(LocalTime.now())
                        .status("Pendente")
                        .endereco(body.endereco())
                        .prioridade(body.prioridade() != null && body.prioridade())
                        .build();
                Pedidos response = pedidosRepository.save(pedidos);
                if (response.getId() == null || response.getId() <= 0) {
                    throw new CustomException("Não foi possível publicar seu pedido.\nTentar novamente mais tarde.");
                }
            }
        }catch (CustomException e){
            throw new CustomException(e.getMessage());
        }
    }

    public List<ResponseClientePedido> buscarPedidosCliente(String status){
        if (status.isEmpty()){
            throw new CustomException("Status do pedido no informado.");
        }
        Usuario usuario = servicosGeral.getUsuario();
        if (status.equals("Pendente")){
            return pedidosRepository.findByStatusPendente(status,usuario.getId());
        }else if(status.equals("Andamento")){
            return pedidosRepository.findByStatusAndamento(status,usuario.getId());
        }else{
            return pedidosRepository.findByStatusFinalizado(status,usuario.getId());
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

    public ResponseClienteTimeLine buscarTimeLine(Long idPedido){
        try{
            ResponseClienteTimeLine publicado = pedidosRepository.findByDates(idPedido);

            return new ResponseClienteTimeLine(
                    publicado.title(),
                    publicado.categoria(),
                    publicado.prestador(),
                    publicado.status(),
                    publicado.dataPublicacao(),
                    publicado.dataModificacao(),
                    publicado.dataFinalizado(),
                    publicado.idPrestador()
            );
        }catch (CustomException e){
            throw new CustomException("Problemas de conexão");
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