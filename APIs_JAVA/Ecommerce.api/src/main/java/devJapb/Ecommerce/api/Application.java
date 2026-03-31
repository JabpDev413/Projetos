package devJapb.Ecommerce.api;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class Application {

	public static void main(String[] args) {
		SpringApplication.run(Application.class, args);
		System.err.println("|-------------------------------------|");
		System.err.println("|           api rodando               |");
		System.err.println("|-------------------------------------|");
	}

}
