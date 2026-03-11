package jabp_dev.Delivery.api.enuns;


public enum StatusPedido {
    PENDENTE("Pendente"),
    PREPARO("Preparo"),
    CAMINHO("Caminho"),
    ENTREGUE("Entregue"),
    CANCELADO("Cancelado");

    private final String descricao;

    StatusPedido(String descricao) {
        this.descricao = descricao;
    }

    public String getDescricao() {
        return descricao;
    }
}
