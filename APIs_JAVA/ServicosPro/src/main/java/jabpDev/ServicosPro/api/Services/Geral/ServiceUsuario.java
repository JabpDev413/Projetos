package jabpDev.ServicosPro.api.Services.Geral;

import jabpDev.ServicosPro.api.Dto.Request.RequestClienteCriarPedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponseClientePedido;
import jabpDev.ServicosPro.api.Dto.Response.ResponseUsuario;
import jabpDev.ServicosPro.api.Entitys.Categorias;
import jabpDev.ServicosPro.api.Entitys.Pedidos;
import jabpDev.ServicosPro.api.Entitys.Usuario;
import jabpDev.ServicosPro.api.Entitys.UsuarioPrestador;
import jabpDev.ServicosPro.api.Exceptions.CustomExeception.CustomException;
import jabpDev.ServicosPro.api.Repositorys.PedidosRepository;
import jabpDev.ServicosPro.api.Repositorys.RepositoryCategorias;
import jabpDev.ServicosPro.api.Repositorys.RepositoryUsuario;
import jakarta.persistence.Column;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import lombok.AllArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

@Service
@AllArgsConstructor
public class ServiceUsuario {

    private RepositoryCategorias repositoryCategorias;
    private ServicosGeral servicosGeral;
    private PedidosRepository pedidosRepository;


    public ResponseUsuario buscarDadosUsuario(){
        Usuario usuario = servicosGeral.getUsuario();
        if (usuario.getTipoUsuario().equals("Cliente")){
            String foto = "";
            if (usuario.getFoto() != null){
                foto = servicosGeral.getUrlInterna() + usuario.getId() + "/" + usuario.getFoto();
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
                    4.6,
                    127L

            );
        }else{
            Optional<Categorias> categorias = repositoryCategorias.findById(usuario.getCategoriaPrestador().getId());
            String foto = "";
            if (usuario.getFoto() != null){
                foto = servicosGeral.getUrlInterna() + usuario.getId() + "/" + usuario.getFoto();
            }
            Long qtdeServicos = pedidosRepository.findByPrestador(usuario.getId());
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
                    4.6,
                    qtdeServicos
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
            Long qtdePedido = pedidosRepository.findByClienteAndStatus(cliente, "Pendente");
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
}