package devJapb.Ecommerce.api.enuns;

public enum PaymentEnum {

    PIX("Pagamento rápido e seguro"),
    CC("Cartão de Credito"),
    BL("Boleto Bancario");

    private final String descricao;

    PaymentEnum(String descricao) {
        this.descricao = descricao;
    }

    public String getDescricao() {
        return descricao;
    }
}
