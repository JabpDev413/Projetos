package devJapb.Ecommerce.api;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableScheduling
public class Application {

	public static void main(String[] args) {
		SpringApplication.run(Application.class, args);
		System.err.println("|-------------------------------------|");
		System.err.println("|           api rodando 9090          |");
		System.err.println("|-------------------------------------|");
	}

}
