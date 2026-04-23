package devJapb.Ecommerce.api.config;

import devJapb.Ecommerce.api.entity.Categoria;
import devJapb.Ecommerce.api.enuns.CategoriaEnum;
import devJapb.Ecommerce.api.repository.CategoriaRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.Arrays;

@Configuration
public class DataInitializer {

    @Bean
    CommandLineRunner initDatabase(CategoriaRepository repository) {
        return args -> {
            if (repository.count() == 0) {
                Arrays.stream(CategoriaEnum.values()).forEach(tipo -> {
                    Categoria categoria = Categoria.builder()
                                    .nome(tipo)
                            .description(tipo.getDescricao())
                            .build();
                    repository.save(categoria);
                });
                System.out.println("Categorias fixas inicializadas com sucesso!");
            }
        };
    }
}
