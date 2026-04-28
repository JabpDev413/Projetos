package devJapb.Ecommerce.api.config;

import devJapb.Ecommerce.api.entity.Categoria;
import devJapb.Ecommerce.api.entity.PaymentMethod;
import devJapb.Ecommerce.api.enuns.CategoriaEnum;
import devJapb.Ecommerce.api.enuns.PaymentEnum;
import devJapb.Ecommerce.api.repository.CategoriaRepository;
import devJapb.Ecommerce.api.repository.PaymentMethodRepository;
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

    @Bean
    CommandLineRunner initDatabasePayment(PaymentMethodRepository repository) {
        return args -> {
            if (repository.count() == 0) {
                Arrays.stream(PaymentEnum.values()).forEach(tipo -> {
                    PaymentMethod paymentMethod = PaymentMethod.builder()
                            .nome(tipo)
                            .description(tipo.getDescricao())
                            .ative(false)
                            .build();
                    repository.save(paymentMethod);
                });
                System.out.println("Metodos de pagamentos fixos inicializados com sucesso!");
            }
        };
    }
}
