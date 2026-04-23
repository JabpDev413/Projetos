package devJapb.Ecommerce.api.enuns;

import devJapb.Ecommerce.api.exceptions.CustomException;

public enum CategoriaEnum {

    ELETRONICOS("Eletrônicos"),
    MODA("Moda e Acessórios"),
    CASA_DECORACAO("Casa e Decoração"),
    BELEZA_SAUDE("Beleza e Saúde"),
    ESPORTES_LAZER("Esportes e Lazer"),
    ALIMENTOS_BEBIDAS("Alimentos e Bebidas"),
    BRINQUEDOS_JOGOS("Brinquedos e Jogos"),
    LIVROS_PAPELARIA("Livros e Papelaria"),
    AUTOMOTIVO("Automotivo"),
    PET_SHOP("Pet Shop");

    private final String descricao;

    CategoriaEnum(String descricao) {
        this.descricao = descricao;
    }

    public String getDescricao() {
        return descricao;
    }

    // Método para converter String (com espaços/acentos) para o Enum
    public static CategoriaEnum fromDescricao(String texto) {
        for (CategoriaEnum cat : CategoriaEnum.values()) {
            if (cat.getDescricao().equalsIgnoreCase(texto.trim())) {
                return cat;
            }
        }
        // Opcional: tenta pelo nome da constante se não achar pela descrição
        try {
            return CategoriaEnum.valueOf(texto.toUpperCase().trim().replace(" ", "_"));
        } catch (IllegalArgumentException e) {
            throw new CustomException("Categoria inválida: " + texto);
        }
    }
}
